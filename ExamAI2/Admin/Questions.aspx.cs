
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using ExamAI2;

namespace ExamAI2.Admin
{
    public partial class Questions : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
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
                LoadQuestions();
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

        // Display questions
        private void LoadQuestions()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string query = @"
                    SELECT Q.QuestionId, S.SubjectName,
                           Q.QuestionText, Q.Difficulty
                    FROM Questions Q
                    INNER JOIN Subjects S
                    ON Q.SubjectId = S.SubjectId
                    ORDER BY Q.QuestionId DESC";

                using (SqlDataAdapter adapter = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    gvQuestions.DataSource = dt;
                    gvQuestions.DataBind();
                }
            }
        }

        // Add question and four options
        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            string question = txtQuestion.Text.Trim();

            string optionA = txtOptionA.Text.Trim();
            string optionB = txtOptionB.Text.Trim();
            string optionC = txtOptionC.Text.Trim();
            string optionD = txtOptionD.Text.Trim();

            string correctAnswer = ddlCorrectAnswer.SelectedValue;
            string difficulty = ddlDifficulty.SelectedValue;

            int subjectId;

            if (!int.TryParse(ddlSubject.SelectedValue, out subjectId))
            {
                ShowMessage("Please select a subject.", false);
                return;
            }

            if (string.IsNullOrWhiteSpace(question))
            {
                ShowMessage("Please enter a question.", false);
                return;
            }

            if (string.IsNullOrWhiteSpace(optionA) ||
                string.IsNullOrWhiteSpace(optionB) ||
                string.IsNullOrWhiteSpace(optionC) ||
                string.IsNullOrWhiteSpace(optionD))
            {
                ShowMessage("Please fill all four options.", false);
                return;
            }

            if (string.IsNullOrWhiteSpace(correctAnswer))
            {
                ShowMessage("Please select the correct answer.", false);
                return;
            }

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    // Insert question
                    string questionQuery = @"
                        INSERT INTO Questions
                        (SubjectId, QuestionText, Difficulty)
                        VALUES
                        (@SubjectId, @QuestionText, @Difficulty);

                        SELECT CAST(SCOPE_IDENTITY() AS INT);";

                    int questionId;

                    using (SqlCommand cmd = new SqlCommand(
                        questionQuery, con, transaction))
                    {
                        cmd.Parameters.Add("@SubjectId", SqlDbType.Int)
                            .Value = subjectId;

                        cmd.Parameters.Add("@QuestionText", SqlDbType.NVarChar, -1)
                            .Value = question;

                        cmd.Parameters.Add("@Difficulty", SqlDbType.NVarChar, 50)
                            .Value = difficulty;

                        questionId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    // Insert four options
                    AddOption(con, transaction, questionId, optionA, correctAnswer == "A");
                    AddOption(con, transaction, questionId, optionB, correctAnswer == "B");
                    AddOption(con, transaction, questionId, optionC, correctAnswer == "C");
                    AddOption(con, transaction, questionId, optionD, correctAnswer == "D");

                    transaction.Commit();

                    txtQuestion.Text = "";
                    txtOptionA.Text = "";
                    txtOptionB.Text = "";
                    txtOptionC.Text = "";
                    txtOptionD.Text = "";

                    ddlSubject.SelectedIndex = 0;
                    ddlCorrectAnswer.SelectedIndex = 0;
                    ddlDifficulty.SelectedIndex = 0;

                    ShowMessage("Question added successfully!", true);
                    LoadQuestions();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();

                    ShowMessage("Error: " +
                        Server.HtmlEncode(ex.Message), false);
                }
            }
        }

        // Insert an individual option
        private void AddOption(
            SqlConnection con,
            SqlTransaction transaction,
            int questionId,
            string optionText,
            bool isCorrect)
        {
            string query = @"
                INSERT INTO Options
                (QuestionId, OptionText, IsCorrect)
                VALUES
                (@QuestionId, @OptionText, @IsCorrect)";

            using (SqlCommand cmd = new SqlCommand(query, con, transaction))
            {
                cmd.Parameters.Add("@QuestionId", SqlDbType.Int)
                    .Value = questionId;

                cmd.Parameters.Add("@OptionText", SqlDbType.NVarChar, -1)
                    .Value = optionText;

                cmd.Parameters.Add("@IsCorrect", SqlDbType.Bit)
                    .Value = isCorrect;

                cmd.ExecuteNonQuery();
            }
        }

        // Delete question and its options
        protected void gvQuestions_RowDeleting(
            object sender, GridViewDeleteEventArgs e)
        {
            int questionId = Convert.ToInt32(
                gvQuestions.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    // Delete options first
                    string optionQuery =
                        "DELETE FROM Options WHERE QuestionId = @QuestionId";

                    using (SqlCommand cmd = new SqlCommand(
                        optionQuery, con, transaction))
                    {
                        cmd.Parameters.Add("@QuestionId", SqlDbType.Int)
                            .Value = questionId;

                        cmd.ExecuteNonQuery();
                    }

                    // Delete question
                    string questionQuery =
                        "DELETE FROM Questions WHERE QuestionId = @QuestionId";

                    using (SqlCommand cmd = new SqlCommand(
                        questionQuery, con, transaction))
                    {
                        cmd.Parameters.Add("@QuestionId", SqlDbType.Int)
                            .Value = questionId;

                        cmd.ExecuteNonQuery();
                    }

                    transaction.Commit();

                    ShowMessage("Question deleted successfully!", true);
                    LoadQuestions();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();

                    ShowMessage("Error: " +
                        Server.HtmlEncode(ex.Message), false);
                }
            }
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;

            lblMessage.ForeColor = success
                ? System.Drawing.Color.LightGreen
                : System.Drawing.Color.Salmon;
        }
    }
}
