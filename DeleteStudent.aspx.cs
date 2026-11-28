using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Student
{
    public partial class DeleteStudent : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["StudentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtRollNo.Text))
            {
                lblMessage.Text = "Please enter a Roll Number.";
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "DELETE FROM Students WHERE RollNo = @RollNo";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@RollNo", txtRollNo.Text.Trim());

                con.Open();

                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Student deleted successfully!";
                    txtRollNo.Text = "";
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Student not found!";
                }
            }
        }
    }
}