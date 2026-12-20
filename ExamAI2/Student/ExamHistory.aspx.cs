
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace ExamAI2.Student
{
    public partial class ExamHistory : System.Web.UI.Page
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
                LoadExamHistory();
            }
        }

        private void LoadExamHistory()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            lblStudentName.Text = Session["FullName"] == null
                ? "Student"
                : Server.HtmlEncode(Session["FullName"].ToString());

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                // 1. LOAD EXAM STATISTICS
                string statsQuery = @"
                    SELECT
                        COUNT(ea.AttemptId) AS TotalAttempts,
                        ISNULL(SUM(
                            CASE
                                WHEN r.ResultId IS NOT NULL THEN 1
                                ELSE 0
                            END
                        ), 0) AS CompletedAttempts
                    FROM ExamAttempts ea
                    LEFT JOIN Results r
                        ON ea.AttemptId = r.AttemptId
                    WHERE ea.UserId = @UserId";

                using (SqlCommand cmd = new SqlCommand(statsQuery, con))
                {
                    cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblTotalAttempts.Text =
                                Convert.ToInt32(reader["TotalAttempts"]).ToString();

                            lblCompletedAttempts.Text =
                                Convert.ToInt32(reader["CompletedAttempts"]).ToString();
                        }
                    }
                }

                // 2. LOAD EXAM HISTORY
                string historyQuery = @"
                    SELECT
                        e.ExamTitle,
                        s.SubjectName,
                        r.Score,
                        r.TotalMarks,
                        r.Percentage,
                        ea.StartTime,
                        ea.Status
                    FROM ExamAttempts ea
                    INNER JOIN Exams e
                        ON ea.ExamId = e.ExamId
                    INNER JOIN Subjects s
                        ON e.SubjectId = s.SubjectId
                    LEFT JOIN Results r
                        ON ea.AttemptId = r.AttemptId
                    WHERE ea.UserId = @UserId
                    ORDER BY ea.StartTime DESC";

                using (SqlCommand cmd = new SqlCommand(historyQuery, con))
                {
                    cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;

                    DataTable dt = new DataTable();

                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(dt);
                    }

                    gvHistory.DataSource = dt;
                    gvHistory.DataBind();

                    if (dt.Rows.Count > 0)
                    {
                        pnlHistory.Visible = true;
                        pnlNoHistory.Visible = false;
                    }
                    else
                    {
                        pnlHistory.Visible = false;
                        pnlNoHistory.Visible = true;
                    }
                }
            }
        }
    }
}
