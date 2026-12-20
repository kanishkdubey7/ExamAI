
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using ExamAI2;

namespace ExamAI2.Student
{
    public partial class StartExam : System.Web.UI.Page
    {
        private int AttemptId
        {
            get
            {
                return Convert.ToInt32(Session["ExamAttemptId"]);
            }
        }

        private List<int> QuestionIds
        {
            get
            {
                return Session["ExamQuestionIds"] as List<int>;
            }
        }

        private int CurrentQuestionIndex
        {
            get
            {
                return Convert.ToInt32(Session["CurrentQuestionIndex"]);
            }
            set
            {
                Session["CurrentQuestionIndex"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null ||
                Session["Role"] == null ||
                Session["Role"].ToString() != "Student")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (Session["ExamAttemptId"] == null)
            {
                if (!IsPostBack)
                {
                    StartNewExam();
                }
                else
                {
                    Response.Redirect("~/Student/Exams.aspx");
                }

                return;
            }

            if (Session["ExamQuestionIds"] == null)
            {
                Response.Redirect("~/Student/Exams.aspx");
                return;
            }

            if (IsPostBack)
            {
                if (IsTimeExpired())
                {
                    CompleteExam();
                    return;
                }

                UpdateTimer();
            }
        }

        private void StartNewExam()
        {
            int examId;

            if (!int.TryParse(Request.QueryString["examId"], out examId))
            {
                Response.Redirect("~/Student/Exams.aspx");
                return;
            }

            int subjectId;
            int totalQuestions;
            int duration;
            string examTitle;

            List<int> selectedQuestions = new List<int>();

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                string examQuery = @"
                    SELECT SubjectId, ExamTitle,
                           TotalQuestions, DurationMinutes
                    FROM Exams
                    WHERE ExamId = @ExamId
                    AND IsActive = 1";

                using (SqlCommand cmd = new SqlCommand(examQuery, con))
                {
                    cmd.Parameters.Add("@ExamId", SqlDbType.Int).Value = examId;

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (!reader.Read())
                        {
                            Response.Redirect("~/Student/Exams.aspx");
                            return;
                        }

                        subjectId = Convert.ToInt32(reader["SubjectId"]);
                        examTitle = reader["ExamTitle"].ToString();
                        totalQuestions = Convert.ToInt32(reader["TotalQuestions"]);
                        duration = Convert.ToInt32(reader["DurationMinutes"]);
                    }
                }

                string questionQuery = @"
                    SELECT TOP (@TotalQuestions) QuestionId
                    FROM Questions
                    WHERE SubjectId = @SubjectId
                    ORDER BY NEWID()";

                using (SqlCommand cmd = new SqlCommand(questionQuery, con))
                {
                    cmd.Parameters.Add("@TotalQuestions", SqlDbType.Int).Value =
                        totalQuestions;

                    cmd.Parameters.Add("@SubjectId", SqlDbType.Int).Value =
                        subjectId;

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            selectedQuestions.Add(
                                Convert.ToInt32(reader["QuestionId"]));
                        }
                    }
                }

                if (selectedQuestions.Count < totalQuestions ||
                    totalQuestions <= 0 ||
                    duration <= 0)
                {
                    lblMessage.Text =
                        "Not enough questions are available for this examination.";

                    btnNext.Enabled = false;
                    btnPrevious.Enabled = false;
                    btnSubmit.Enabled = false;
                    return;
                }

                string attemptQuery = @"
                    INSERT INTO ExamAttempts
                    (UserId, ExamId, StartTime, Status)
                    OUTPUT INSERTED.AttemptId
                    VALUES
                    (@UserId, @ExamId, GETDATE(), 'InProgress')";

                using (SqlCommand cmd = new SqlCommand(attemptQuery, con))
                {
                    cmd.Parameters.Add("@UserId", SqlDbType.Int).Value =
                        Convert.ToInt32(Session["UserId"]);

                    cmd.Parameters.Add("@ExamId", SqlDbType.Int).Value =
                        examId;

                    Session["ExamAttemptId"] =
                        Convert.ToInt32(cmd.ExecuteScalar());
                }
            }

            Session["ExamQuestionIds"] = selectedQuestions;
            Session["CurrentQuestionIndex"] = 0;
            Session["ExamId"] = examId;
            Session["ExamTitle"] = examTitle;
            Session["ExamDuration"] = duration;

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                string query = @"
                    SELECT StartTime
                    FROM ExamAttempts
                    WHERE AttemptId = @AttemptId";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value =
                        AttemptId;

                    Session["ExamStartTime"] =
                        Convert.ToDateTime(cmd.ExecuteScalar());
                }
            }

            BindQuestion();
        }

        private void BindQuestion()
        {
            List<int> ids = QuestionIds;

            if (ids == null || ids.Count == 0)
            {
                Response.Redirect("~/Student/Exams.aspx");
                return;
            }

            int index = CurrentQuestionIndex;

            if (index < 0 || index >= ids.Count)
            {
                return;
            }

            int questionId = ids[index];

            lblExamTitle.Text = Session["ExamTitle"].ToString();

            rblOptions.Items.Clear();

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                string questionQuery = @"
                    SELECT QuestionText
                    FROM Questions
                    WHERE QuestionId = @QuestionId";

                using (SqlCommand cmd = new SqlCommand(questionQuery, con))
                {
                    cmd.Parameters.Add("@QuestionId", SqlDbType.Int).Value =
                        questionId;

                    object result = cmd.ExecuteScalar();

                    lblQuestionText.Text =
                        result == null || result == DBNull.Value
                        ? "Question not found."
                        : result.ToString();
                }

                string optionQuery = @"
                    SELECT OptionId, OptionText
                    FROM Options
                    WHERE QuestionId = @QuestionId
                    ORDER BY OptionId";

                using (SqlCommand cmd = new SqlCommand(optionQuery, con))
                {
                    cmd.Parameters.Add("@QuestionId", SqlDbType.Int).Value =
                        questionId;

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            rblOptions.Items.Add(
                                new ListItem(
                                    reader["OptionText"].ToString(),
                                    reader["OptionId"].ToString()
                                )
                            );
                        }
                    }
                }

                string answerQuery = @"
                    SELECT SelectedOptionId
                    FROM StudentAnswers
                    WHERE AttemptId = @AttemptId
                    AND QuestionId = @QuestionId";

                using (SqlCommand cmd = new SqlCommand(answerQuery, con))
                {
                    cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value =
                        AttemptId;

                    cmd.Parameters.Add("@QuestionId", SqlDbType.Int).Value =
                        questionId;

                    object answer = cmd.ExecuteScalar();

                    if (answer != null && answer != DBNull.Value)
                    {
                        ListItem selected =
                            rblOptions.Items.FindByValue(answer.ToString());

                        if (selected != null)
                        {
                            selected.Selected = true;
                        }
                    }
                }
            }

            lblQuestionNumber.Text =
                "Question " + (index + 1) + " of " + ids.Count;

            int answered = GetAnsweredCount();

            lblProgress.Text =
                answered + " / " + ids.Count + " Answered";

            double percentage =
                ((double)(index + 1) / ids.Count) * 100;

            progressFill.Style["width"] = percentage + "%";

            btnPrevious.Enabled = index > 0;

            btnNext.Visible = index < ids.Count - 1;

            btnSubmit.Visible = index == ids.Count - 1;

            UpdateTimer();
        }

        private void SaveCurrentAnswer()
        {
            if (rblOptions.SelectedValue == "")
            {
                return;
            }

            int questionId = QuestionIds[CurrentQuestionIndex];

            int selectedOptionId =
                Convert.ToInt32(rblOptions.SelectedValue);

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                string query = @"
                    IF EXISTS
                    (
                        SELECT 1
                        FROM StudentAnswers
                        WHERE AttemptId = @AttemptId
                        AND QuestionId = @QuestionId
                    )
                    BEGIN
                        UPDATE StudentAnswers
                        SET SelectedOptionId = @OptionId
                        WHERE AttemptId = @AttemptId
                        AND QuestionId = @QuestionId
                    END
                    ELSE
                    BEGIN
                        INSERT INTO StudentAnswers
                        (AttemptId, QuestionId, SelectedOptionId)
                        VALUES
                        (@AttemptId, @QuestionId, @OptionId)
                    END";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value =
                        AttemptId;

                    cmd.Parameters.Add("@QuestionId", SqlDbType.Int).Value =
                        questionId;

                    cmd.Parameters.Add("@OptionId", SqlDbType.Int).Value =
                        selectedOptionId;

                    cmd.ExecuteNonQuery();
                }
            }
        }

        private int GetAnsweredCount()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                string query = @"
                    SELECT COUNT(*)
                    FROM StudentAnswers
                    WHERE AttemptId = @AttemptId";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value =
                        AttemptId;

                    return Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            if (IsTimeExpired())
            {
                CompleteExam();
                return;
            }

            SaveCurrentAnswer();

            if (CurrentQuestionIndex < QuestionIds.Count - 1)
            {
                CurrentQuestionIndex++;
            }

            BindQuestion();
        }

        protected void btnPrevious_Click(object sender, EventArgs e)
        {
            if (IsTimeExpired())
            {
                CompleteExam();
                return;
            }

            SaveCurrentAnswer();

            if (CurrentQuestionIndex > 0)
            {
                CurrentQuestionIndex--;
            }

            BindQuestion();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Session["ExamAttemptId"] == null)
            {
                Response.Redirect("~/Student/Exams.aspx");
                return;
            }

            if (!IsTimeExpired())
            {
                SaveCurrentAnswer();
            }

            CompleteExam();
        }

        private bool IsTimeExpired()
        {
            if (Session["ExamStartTime"] == null ||
                Session["ExamDuration"] == null)
            {
                return false;
            }

            DateTime startTime =
                Convert.ToDateTime(Session["ExamStartTime"]);

            int duration =
                Convert.ToInt32(Session["ExamDuration"]);

            return DateTime.Now >= startTime.AddMinutes(duration);
        }

        private void UpdateTimer()
        {
            if (Session["ExamStartTime"] == null ||
                Session["ExamDuration"] == null)
            {
                return;
            }

            DateTime startTime =
                Convert.ToDateTime(Session["ExamStartTime"]);

            int duration =
                Convert.ToInt32(Session["ExamDuration"]);

            DateTime endTime = startTime.AddMinutes(duration);

            int remaining =
                (int)Math.Ceiling(
                    (endTime - DateTime.Now).TotalSeconds);

            if (remaining < 0)
            {
                remaining = 0;
            }

            hfRemainingSeconds.Value = remaining.ToString();
        }

        private void CompleteExam()
        {
            if (Session["ExamAttemptId"] == null)
            {
                Response.Redirect("~/Student/Exams.aspx");
                return;
            }

            int attemptId = AttemptId;

            List<int> ids = QuestionIds;

            if (ids == null || ids.Count == 0)
            {
                Response.Redirect("~/Student/Exams.aspx");
                return;
            }

            int totalMarks = ids.Count;
            int score = 0;

            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();

                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    string scoreQuery = @"
                        SELECT COUNT(*)
                        FROM StudentAnswers SA
                        INNER JOIN Options O
                            ON SA.SelectedOptionId = O.OptionId
                        INNER JOIN Questions Q
                            ON SA.QuestionId = Q.QuestionId
                            AND O.QuestionId = Q.QuestionId
                        WHERE SA.AttemptId = @AttemptId
                        AND O.IsCorrect = 1";

                    using (SqlCommand cmd =
                        new SqlCommand(scoreQuery, con, transaction))
                    {
                        cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value =
                            attemptId;

                        score = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    double percentage =
                        totalMarks == 0
                        ? 0
                        : (double)score / totalMarks * 100;

                    string updateQuery = @"
                        UPDATE ExamAttempts
                        SET EndTime = GETDATE(),
                            Status = 'Completed'
                        WHERE AttemptId = @AttemptId
                        AND Status = 'InProgress'";

                    int updated;

                    using (SqlCommand cmd =
                        new SqlCommand(updateQuery, con, transaction))
                    {
                        cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value =
                            attemptId;

                        updated = cmd.ExecuteNonQuery();
                    }

                    if (updated == 0)
                    {
                        transaction.Rollback();

                        Response.Redirect(
                            "~/Student/Result.aspx?attemptId=" + attemptId);

                        return;
                    }

                    string resultQuery = @"
                        INSERT INTO Results
                        (AttemptId, Score, TotalMarks,
                         Percentage, CompletedAt)
                        VALUES
                        (@AttemptId, @Score, @TotalMarks,
                         @Percentage, GETDATE())";

                    using (SqlCommand cmd =
                        new SqlCommand(resultQuery, con, transaction))
                    {
                        cmd.Parameters.Add("@AttemptId", SqlDbType.Int).Value =
                            attemptId;

                        cmd.Parameters.Add("@Score", SqlDbType.Int).Value =
                            score;

                        cmd.Parameters.Add("@TotalMarks", SqlDbType.Int).Value =
                            totalMarks;

                        cmd.Parameters.Add("@Percentage", SqlDbType.Float).Value =
                            percentage;

                        cmd.ExecuteNonQuery();
                    }

                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }

            Session.Remove("ExamAttemptId");
            Session.Remove("ExamQuestionIds");
            Session.Remove("CurrentQuestionIndex");
            Session.Remove("ExamId");
            Session.Remove("ExamTitle");
            Session.Remove("ExamDuration");
            Session.Remove("ExamStartTime");

            Response.Redirect(
                "~/Student/Result.aspx?attemptId=" + attemptId);
        }
    }
}
