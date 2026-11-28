using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Student
{
    public partial class EditStudent : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["StudentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Students WHERE RollNo=@RollNo";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@RollNo", txtSearchRollNo.Text.Trim());

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtFullName.Text = dr["FullName"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtBranch.Text = dr["Branch"].ToString();
                    txtSemester.Text = dr["Semester"].ToString();
                    txtCgpa.Text = dr["Cgpa"].ToString();
                    txtGender.Text = dr["Gender"].ToString();
                    txtFeePaid.Text = Convert.ToBoolean(dr["FeePaid"]).ToString();

                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Student found! You can edit the details.";
                }
                else
                {
                    lblMessage.Text = "Student not found!";
                }

                dr.Close();
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int semester;
            decimal cgpa;
            bool feePaid;

            if (!int.TryParse(txtSemester.Text, out semester) ||
                !decimal.TryParse(txtCgpa.Text, out cgpa) ||
                !bool.TryParse(txtFeePaid.Text, out feePaid))
            {
                lblMessage.Text = "Enter valid Semester, CGPA and Fee Paid values.";
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"UPDATE Students SET
                    FullName=@FullName,
                    Email=@Email,
                    Branch=@Branch,
                    Semester=@Semester,
                    Cgpa=@Cgpa,
                    Gender=@Gender,
                    FeePaid=@FeePaid
                    WHERE RollNo=@RollNo";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@RollNo", txtSearchRollNo.Text.Trim());
                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Branch", txtBranch.Text.Trim());
                cmd.Parameters.AddWithValue("@Semester", semester);
                cmd.Parameters.AddWithValue("@Cgpa", cgpa);
                cmd.Parameters.AddWithValue("@Gender", txtGender.Text.Trim());
                cmd.Parameters.AddWithValue("@FeePaid", feePaid);

                con.Open();

                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Student details updated successfully!";
                }
                else
                {
                    lblMessage.Text = "Student not found. Nothing updated.";
                }
            }
        }
    }
}