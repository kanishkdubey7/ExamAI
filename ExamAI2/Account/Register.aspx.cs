using System;
using System.Data.SqlClient;
using System.Security.Cryptography;
using ExamAI2;

namespace ExamAI2.Account
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            // Check empty fields
            if (string.IsNullOrWhiteSpace(name) ||
                string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(password) ||
                string.IsNullOrWhiteSpace(confirmPassword))
            {
                ShowMessage("Please fill in all fields.", false);
                return;
            }

            // Validate email
            try
            {
                var address = new System.Net.Mail.MailAddress(email);

                if (address.Address != email)
                {
                    ShowMessage("Please enter a valid email address.", false);
                    return;
                }
            }
            catch
            {
                ShowMessage("Please enter a valid email address.", false);
                return;
            }

            // Check password length
            if (password.Length < 8)
            {
                ShowMessage("Password must contain at least 8 characters.", false);
                return;
            }

            // Confirm password
            if (password != confirmPassword)
            {
                ShowMessage("Passwords do not match.", false);
                return;
            }

            string passwordHash = HashPassword(password);

            try
            {
                using (SqlConnection con = Database.GetConnection())
                {
                    con.Open();

                    string query = @"INSERT INTO Users
                                     (FullName, Email, PasswordHash, Role)
                                     VALUES
                                     (@FullName, @Email, @PasswordHash, @Role)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", name);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@PasswordHash", passwordHash);
                        cmd.Parameters.AddWithValue("@Role", "Student");

                        cmd.ExecuteNonQuery();
                    }
                }

                ShowMessage("Account created successfully! You can now log in.", true);

                txtName.Text = "";
                txtEmail.Text = "";
                txtPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2601 || ex.Number == 2627)
                {
                    ShowMessage("This email address is already registered.", false);
                }
                else
                {
                    ShowMessage("Database error. Please try again.", false);
                    System.Diagnostics.Debug.WriteLine(ex.Message);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Something went wrong. Please try again.", false);
                System.Diagnostics.Debug.WriteLine(ex.Message);
            }
        }

        // Secure password hashing
        private string HashPassword(string password)
        {
            byte[] salt = new byte[16];

            using (var generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(salt);
            }

            using (var pbkdf2 = new Rfc2898DeriveBytes(
                password, salt, 100000, HashAlgorithmName.SHA256))
            {
                byte[] hash = pbkdf2.GetBytes(32);

                return Convert.ToBase64String(salt) + "." +
                       Convert.ToBase64String(hash);
            }
        }

        // Display messages
        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;

            lblMessage.ForeColor = success
                ? System.Drawing.Color.LightGreen
                : System.Drawing.Color.OrangeRed;
        }
    }
}