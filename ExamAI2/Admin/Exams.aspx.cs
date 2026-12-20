
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using ExamAI2;

namespace ExamAI2.Admin
{
    public partial class Exams : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Admin access protection
            if (Session["UserId"] == null ||
                Session["Role"] == null ||
                Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadSubjects();
                LoadExams();
            }
        }

        // Load subjects into dropdown
        private void LoadSubjects()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string query = "SELECT SubjectId, SubjectName FROM Subjects ORDER BY SubjectName";

                using (SqlDataAdapter adapter = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    ddlSubject.DataSource = dt;
                    ddlSubject.DataTextField = "SubjectName";
                    ddlSubject.DataValueField = "SubjectId";
                    ddlSubject.DataBind();

                    ddlSubject.Items.Insert(0,
                        new ListItem("Select a subject", ""));
                }
            }
        }

        // Load all exams into GridView
        private void LoadExams()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string query = @"
                    SELECT E.ExamId, E.ExamTitle,
                           S.SubjectName,
                           E.DurationMinutes,
                           E.TotalQuestions,
                           E.IsActive
                    FROM Exams E
                    INNER JOIN Subjects S
                    ON E.SubjectId = S.SubjectId
                    ORDER BY E.ExamId DESC";

                using (SqlDataAdapter adapter = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    gvExams.DataSource = dt;
                    gvExams.DataBind();
                }
            }
        }

        // Create a new exam
        protected void btnCreateExam_Click(object sender, EventArgs e)
        {
            string title = txtExamTitle.Text.Trim();

            int subjectId;
            int duration;
            int totalQuestions;

            if (string.IsNullOrWhiteSpace(ddlSubject.SelectedValue) ||
                !int.TryParse(ddlSubject.SelectedValue, out subjectId))
            {
                ShowMessage("Please select a subject.", false);
                return;
            }

            if (string.IsNullOrWhiteSpace(title))
            {
                ShowMessage("Please enter an exam title.", false);
                return;
            }

            if (!int.TryParse(txtDuration.Text, out duration) || duration <= 0)
            {
                ShowMessage("Enter a valid duration in minutes.", false);
                return;
            }

            if (!int.TryParse(txtTotalQuestions.Text, out totalQuestions) ||
                totalQuestions <= 0)
            {
                ShowMessage("Enter a valid number of questions.", false);
                return;
            }

            try
            {
                using (SqlConnection con = Database.GetConnection())
                {
                    con.Open();

                    string query = @"
                        INSERT INTO Exams
                        (SubjectId, ExamTitle, DurationMinutes,
                         TotalQuestions, IsActive)
                        VALUES
                        (@SubjectId, @ExamTitle, @DurationMinutes,
                         @TotalQuestions, @IsActive)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@SubjectId", SqlDbType.Int)
                            .Value = subjectId;

                        cmd.Parameters.Add("@ExamTitle", SqlDbType.NVarChar, 200)
                            .Value = title;

                        cmd.Parameters.Add("@DurationMinutes", SqlDbType.Int)
                            .Value = duration;

                        cmd.Parameters.Add("@TotalQuestions", SqlDbType.Int)
                            .Value = totalQuestions;

                        cmd.Parameters.Add("@IsActive", SqlDbType.Bit)
                            .Value = chkActive.Checked;

                        cmd.ExecuteNonQuery();
                    }
                }

                txtExamTitle.Text = "";
                txtDuration.Text = "";
                txtTotalQuestions.Text = "";
                ddlSubject.SelectedIndex = 0;
                chkActive.Checked = true;

                ShowMessage("Exam created successfully!", true);
                LoadExams();
            }
            catch (SqlException ex)
            {
                ShowMessage("Database error: " +
                    Server.HtmlEncode(ex.Message), false);
            }
        }

        // Delete an exam
        protected void gvExams_RowDeleting(
            object sender, GridViewDeleteEventArgs e)
        {
            int examId = Convert.ToInt32(
                gvExams.DataKeys[e.RowIndex].Value);

            try
            {
                using (SqlConnection con = Database.GetConnection())
                {
                    con.Open();

                    string query = "DELETE FROM Exams WHERE ExamId = @ExamId";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@ExamId", SqlDbType.Int)
                            .Value = examId;

                        cmd.ExecuteNonQuery();
                    }
                }

                ShowMessage("Exam deleted successfully!", true);
                LoadExams();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547)
                {
                    ShowMessage(
                        "This exam has attempts or results associated with it and cannot be deleted.",
                        false);
                }
                else
                {
                    ShowMessage("Database error: " +
                        Server.HtmlEncode(ex.Message), false);
                }
            }
        }

        // Show messages
        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;

            lblMessage.ForeColor = success
                ? System.Drawing.Color.LightGreen
                : System.Drawing.Color.Salmon;
        }
    }
}
