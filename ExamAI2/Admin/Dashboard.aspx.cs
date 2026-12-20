
using System;
using System.Data.SqlClient;
using ExamAI2;

namespace ExamAI2.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check admin login
            if (Session["UserId"] == null ||
                Session["Role"] == null ||
                Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadAdminDetails();
                LoadStatistics();
            }
        }

        // Display administrator name
        private void LoadAdminDetails()
        {
            string adminName = Session["FullName"].ToString();

            lblAdminName.Text = Server.HtmlEncode(adminName);
            lblWelcomeName.Text = Server.HtmlEncode(adminName);
        }

        // Load platform statistics
        private void LoadStatistics()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                // Registered students
                string studentQuery =
                    "SELECT COUNT(*) FROM Users WHERE Role = 'Student'";

                using (SqlCommand cmd = new SqlCommand(studentQuery, con))
                {
                    lblStudents.Text = cmd.ExecuteScalar().ToString();
                }

                // Total subjects
                string subjectQuery =
                    "SELECT COUNT(*) FROM Subjects";

                using (SqlCommand cmd = new SqlCommand(subjectQuery, con))
                {
                    lblSubjects.Text = cmd.ExecuteScalar().ToString();
                }

                // Total examinations
                string examQuery =
                    "SELECT COUNT(*) FROM Exams";

                using (SqlCommand cmd = new SqlCommand(examQuery, con))
                {
                    lblExams.Text = cmd.ExecuteScalar().ToString();
                }

                // Total questions
                string questionQuery =
                    "SELECT COUNT(*) FROM Questions";

                using (SqlCommand cmd = new SqlCommand(questionQuery, con))
                {
                    lblQuestions.Text = cmd.ExecuteScalar().ToString();
                }
            }
        }
    }
}
