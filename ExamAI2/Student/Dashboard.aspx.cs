
using System;
using System.Data;
using System.Data.SqlClient;
using ExamAI2;

namespace ExamAI2.Student
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check student login
            if (Session["UserId"] == null ||
                Session["Role"] == null ||
                Session["Role"].ToString() != "Student")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStudentDetails();
                LoadDashboardStatistics();
                LoadSubjects();
            }
        }

        // Display student name
        private void LoadStudentDetails()
        {
            string studentName = Session["FullName"].ToString();

            lblTopName.Text = Server.HtmlEncode(studentName);
            lblStudentName.Text = Server.HtmlEncode(studentName);
        }

        // Load dashboard statistics
        private void LoadDashboardStatistics()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                // Total subjects
                string subjectQuery =
                    "SELECT COUNT(*) FROM Subjects";

                using (SqlCommand cmd = new SqlCommand(subjectQuery, con))
                {
                    lblSubjects.Text = cmd.ExecuteScalar().ToString();
                }

                // Active exams
                string examQuery =
                    "SELECT COUNT(*) FROM Exams WHERE IsActive = 1";

                using (SqlCommand cmd = new SqlCommand(examQuery, con))
                {
                    lblExams.Text = cmd.ExecuteScalar().ToString();
                }

                // Completed exams attempted by student
                string attemptQuery =
                    @"SELECT COUNT(*)
                      FROM ExamAttempts
                      WHERE UserId = @UserId
                      AND Status = 'Completed'";

                using (SqlCommand cmd = new SqlCommand(attemptQuery, con))
                {
                    cmd.Parameters.AddWithValue(
                        "@UserId", Convert.ToInt32(Session["UserId"]));

                    lblAttempts.Text = cmd.ExecuteScalar().ToString();
                }
            }
        }

        // Load subjects from database
        private void LoadSubjects()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string query =
                    @"SELECT SubjectName, Description
                      FROM Subjects
                      ORDER BY SubjectName";

                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();

                    adapter.Fill(dt);

                    rptSubjects.DataSource = dt;
                    rptSubjects.DataBind();

                    lblNoSubjects.Visible = dt.Rows.Count == 0;
                }
            }
        }
    }
}

