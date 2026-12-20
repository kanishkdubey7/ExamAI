
using System;
using System.Data;
using System.Data.SqlClient;
using ExamAI2;

namespace ExamAI2.Student
{
    public partial class Exams : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check whether student is logged in
            if (Session["UserId"] == null ||
                Session["Role"] == null ||
                Session["Role"].ToString() != "Student")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            // Load examinations only on the first page load
            if (!IsPostBack)
            {
                LoadAvailableExams();
            }
        }

        // ==========================================
        // LOAD AVAILABLE EXAMINATIONS
        // ==========================================

        private void LoadAvailableExams()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string query = @"
                    SELECT
                        E.ExamId,
                        E.ExamTitle,
                        E.DurationMinutes,
                        E.TotalQuestions,
                        S.SubjectName
                    FROM Exams E
                    INNER JOIN Subjects S
                        ON E.SubjectId = S.SubjectId
                    WHERE E.IsActive = 1
                    ORDER BY E.ExamId DESC";

                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();

                    adapter.Fill(dt);

                    // Bind examinations to Repeater
                    rptExams.DataSource = dt;
                    rptExams.DataBind();

                    // Show message if no exams exist
                    pnlNoExams.Visible =
                        dt.Rows.Count == 0;
                }
            }
        }
    }
}
