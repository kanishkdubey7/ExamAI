
using System;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Web.UI;
using ExamAI2;

namespace ExamAI2.Admin
{
    public partial class ResetAdmin : System.Web.UI.Page
    {
        protected void btnReset_Click(object sender, EventArgs e)
        {
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            if (password.Length < 8)
            {
                ShowMessage("Password must contain at least 8 characters.");
                return;
            }

            if (password != confirmPassword)
            {
                ShowMessage("Passwords do not match.");
                return;
            }

            try
            {
                byte[] salt = new byte[16];

                using (var random = RandomNumberGenerator.Create())
                {
                    random.GetBytes(salt);
                }

                string passwordHash;

                using (var pbkdf2 = new Rfc2898DeriveBytes(
                    password, salt, 100000, HashAlgorithmName.SHA256))
                {
                    byte[] hash = pbkdf2.GetBytes(32);

                    passwordHash =
                        Convert.ToBase64String(salt) + "." +
                        Convert.ToBase64String(hash);
                }

                using (SqlConnection con = Database.GetConnection())
                {
                    con.Open();

                    string query = @"UPDATE Users
                                     SET PasswordHash = @PasswordHash
                                     WHERE Email = @Email
                                     AND Role = 'Admin'";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@PasswordHash",
                            SqlDbType.NVarChar, 255).Value = passwordHash;

                        cmd.Parameters.Add("@Email",
                            SqlDbType.NVarChar, 255).Value =
                            "admin@examai.com";

                        int rows = cmd.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            txtPassword.Text = "";
                            txtConfirmPassword.Text = "";

                            ShowMessage("Admin password reset successfully!");
                        }
                        else
                        {
                            ShowMessage("Admin account not found!");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + Server.HtmlEncode(ex.Message));
            }
        }

        private void ShowMessage(string message)
        {
            lblMessage.Text = message;
        }
    }
}
