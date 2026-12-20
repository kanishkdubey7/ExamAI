
using System;
using System.Data.SqlClient;
using System.Security.Cryptography;
using ExamAI2;

namespace ExamAI2.Account
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(password))
            {
                ShowMessage("Please enter email and password.", false);
                return;
            }

            try
            {
                using (SqlConnection con = Database.GetConnection())
                {
                    con.Open();

                    string query = @"SELECT UserId, FullName, PasswordHash, Role
                                     FROM Users
                                     WHERE Email = @Email";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string storedHash =
                                    reader["PasswordHash"].ToString();

                                if (VerifyPassword(password, storedHash))
                                {
                                    Session["UserId"] = reader["UserId"];
                                    Session["FullName"] =
                                        reader["FullName"].ToString();

                                    Session["Role"] =
                                        reader["Role"].ToString();

                                    string role =
                                        reader["Role"].ToString();

                                    if (role == "Admin")
                                    {
                                        Response.Redirect(
                                            "~/Admin/Dashboard.aspx");
                                    }
                                    else
                                    {
                                        Response.Redirect(
                                            "~/Student/Dashboard.aspx");
                                    }
                                }
                                else
                                {
                                    ShowMessage(
                                        "Incorrect email or password.", false);
                                }
                            }
                            else
                            {
                                ShowMessage(
                                    "Incorrect email or password.", false);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage(
                    "Something went wrong. Please try again.", false);

                System.Diagnostics.Debug.WriteLine(ex.Message);
            }
        }

        private bool VerifyPassword(string password, string storedHash)
        {
            try
            {
                string[] parts = storedHash.Split('.');

                if (parts.Length != 2)
                    return false;

                byte[] salt = Convert.FromBase64String(parts[0]);
                byte[] originalHash = Convert.FromBase64String(parts[1]);

                using (var pbkdf2 = new Rfc2898DeriveBytes(
                    password, salt, 100000, HashAlgorithmName.SHA256))
                {
                    byte[] newHash = pbkdf2.GetBytes(32);

                    if (newHash.Length != originalHash.Length)
                        return false;

                    int difference = 0;

                    for (int i = 0; i < newHash.Length; i++)
                    {
                        difference |= newHash[i] ^ originalHash[i];
                    }

                    return difference == 0;
                }
            }
            catch
            {
                return false;
            }
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;

            lblMessage.ForeColor = success
                ? System.Drawing.Color.LightGreen
                : System.Drawing.Color.OrangeRed;
        }
    }
}
