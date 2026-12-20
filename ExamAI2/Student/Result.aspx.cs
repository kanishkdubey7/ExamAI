
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace ExamAI2.Student
{
    public partial class Result : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"] == null)
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (Session["Role"].ToString() != "Student")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadResult();
            }
        }

        private void LoadResult()
        {
            int attemptId;
            int userId;

            if (!int.TryParse(Request.QueryString["attemptId"], out attemptId))
            {
                ShowError("Invalid exam attempt ID.");
                return;
            }

            if (!int.TryParse(Session["UserId"].ToString(), out userId))
            {
                ShowError("Invalid student session. Please log in again.");
                return;
            }

            try
            {
                using (SqlConnection con = Database.GetConnection())
                {
                    string query = @"
                        SELECT
                            u.FullName,
                            e.ExamTitle,
                            s.SubjectName,
                            r.Score,
                            r.TotalMarks,
                            r.Percentage,
                            r.CompletedAt
                        FROM Results r
                        INNER JOIN ExamAttempts ea
                            ON r.AttemptId = ea.AttemptId
                        INNER JOIN Users u
                            ON ea.UserId = u.UserId
                        INNER JOIN Exams e
                            ON ea.ExamId = e.ExamId
                        INNER JOIN Subjects s
                            ON e.SubjectId = s.SubjectId
                        WHERE r.AttemptId = @AttemptId
                        AND ea.UserId = @UserId";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value = attemptId;
                        cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;

                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblStudentName.Text =
                                    Server.HtmlEncode(reader["FullName"].ToString());

                                lblExamTitle.Text =
                                    Server.HtmlEncode(reader["ExamTitle"].ToString());

                                lblSubject.Text =
                                    Server.HtmlEncode(reader["SubjectName"].ToString());

                                decimal score =
                                    Convert.ToDecimal(reader["Score"]);

                                decimal totalMarks =
                                    Convert.ToDecimal(reader["TotalMarks"]);

                                decimal percentage =
                                    Convert.ToDecimal(reader["Percentage"]);

                                lblScore.Text = score.ToString("0.##");
                                lblTotalMarks.Text = totalMarks.ToString("0.##");

                                lblPercentage.Text =
                                    percentage.ToString("0.##") + "%";

                                lblCompletedAt.Text =
                                    Convert.ToDateTime(reader["CompletedAt"])
                                    .ToString("dd MMM yyyy, hh:mm tt");

                                decimal progress =
                                    Math.Max(0, Math.Min(100, percentage));

                                pnlProgressFill.Style["width"] =
                                    progress.ToString("0.##") + "%";

                                pnlResult.Visible = true;
                                pnlError.Visible = false;
                            }
                            else
                            {
                                ShowError("No result found. Please ensure that your exam was submitted successfully.");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(ex.ToString());

                ShowError("Unable to load your result. Please check the database.");
            }
        }

        private void ShowError(string message)
        {
            pnlResult.Visible = false;
            pnlError.Visible = true;
            lblMessage.Text = Server.HtmlEncode(message);
        }
    }
}
