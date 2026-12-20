
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using ExamAI2;

namespace ExamAI2.Admin
{
    public partial class Subjects : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Only Admin users can access this page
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
            }
        }

        // Display all subjects
        private void LoadSubjects()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string query = @"SELECT SubjectId, SubjectName, Description
                                 FROM Subjects
                                 ORDER BY SubjectId DESC";

                using (SqlDataAdapter adapter = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    gvSubjects.DataSource = dt;
                    gvSubjects.DataBind();
                }
            }
        }

        // Add a new subject
        protected void btnAddSubject_Click(object sender, EventArgs e)
        {
            string subjectName = txtSubjectName.Text.Trim();
            string description = txtDescription.Text.Trim();

            if (string.IsNullOrWhiteSpace(subjectName))
            {
                ShowMessage("Please enter a subject name.", false);
                return;
            }

            try
            {
                using (SqlConnection con = Database.GetConnection())
                {
                    con.Open();

                    string query = @"INSERT INTO Subjects
                                     (SubjectName, Description)
                                     VALUES (@SubjectName, @Description)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@SubjectName", SqlDbType.NVarChar, 100)
                            .Value = subjectName;

                        cmd.Parameters.Add("@Description", SqlDbType.NVarChar, -1)
                            .Value = description;

                        cmd.ExecuteNonQuery();
                    }
                }

                txtSubjectName.Text = "";
                txtDescription.Text = "";

                ShowMessage("Subject added successfully!", true);
                LoadSubjects();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627 || ex.Number == 2601)
                {
                    ShowMessage("This subject already exists.", false);
                }
                else
                {
                    ShowMessage("Database error: " + Server.HtmlEncode(ex.Message), false);
                }
            }
        }

        // Delete a subject
        protected void gvSubjects_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int subjectId = Convert.ToInt32(
                gvSubjects.DataKeys[e.RowIndex].Value);

            try
            {
                using (SqlConnection con = Database.GetConnection())
                {
                    con.Open();

                    string query = @"DELETE FROM Subjects
                                     WHERE SubjectId = @SubjectId";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@SubjectId", SqlDbType.Int)
                            .Value = subjectId;

                        cmd.ExecuteNonQuery();
                    }
                }

                ShowMessage("Subject deleted successfully!", true);
                LoadSubjects();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547)
                {
                    ShowMessage(
                        "This subject is being used by exams or questions and cannot be deleted.",
                        false);
                }
                else
                {
                    ShowMessage("Database error: " + Server.HtmlEncode(ex.Message), false);
                }
            }
        }

        // Display success or error message
        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = success
                ? System.Drawing.Color.LightGreen
                : System.Drawing.Color.Salmon;
        }
    }
}
