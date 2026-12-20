
using System;

namespace ExamAI2
{
    public partial class TestConnection : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Database.TestConnection())
                {
                    lblStatus.Text = "✓ Database Connected Successfully!";
                    lblStatus.ForeColor = System.Drawing.Color.LightGreen;
                }
                else
                {
                    lblStatus.Text = "✗ Database Connection Failed!";
                    lblStatus.ForeColor = System.Drawing.Color.OrangeRed;
                }
            }
        }
    }
}
