
using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Student
{
    public partial class AddStudent : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string rollNo = txtRollNo.Text.Trim();
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string branch = txtBranch.Text.Trim();

            int semester;
            decimal cgpa;
            DateTime admissionDate;

            if (rollNo == "" || fullName == "" ||
                branch == "" || ddlSemester.SelectedValue == "" ||
                ddlGender.SelectedValue == "" ||
                txtCgpa.Text.Trim() == "" ||
                txtAdmissionDate.Text.Trim() == "")
            {
                lblMessage.Text = "Please fill all required fields.";
                lblMessage.ForeColor =
                    System.Drawing.Color.Red;
                return;
            }

            if (!int.TryParse(ddlSemester.SelectedValue, out semester) ||
                !decimal.TryParse(txtCgpa.Text, out cgpa) ||
                !DateTime.TryParse(txtAdmissionDate.Text, out admissionDate))
            {
                lblMessage.Text = "Please enter valid details.";
                lblMessage.ForeColor =
                    System.Drawing.Color.Red;
                return;
            }

            if (cgpa < 0 || cgpa > 10)
            {
                lblMessage.Text = "CGPA must be between 0 and 10.";
                lblMessage.ForeColor =
                    System.Drawing.Color.Red;
                return;
            }

            string connectionString =
                ConfigurationManager.ConnectionStrings["StudentDB"]
                .ConnectionString;

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                string query = @"
                    INSERT INTO Students
                    (RollNo, FullName, Email, Branch, Semester,
                     Cgpa, Gender, FeePaid, AdmissionDate)
                    VALUES
                    (@RollNo, @FullName, @Email, @Branch, @Semester,
                     @Cgpa, @Gender, @FeePaid, @AdmissionDate)";

                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RollNo", rollNo);
                    cmd.Parameters.AddWithValue("@FullName", fullName);

                    cmd.Parameters.AddWithValue("@Email",
                        string.IsNullOrWhiteSpace(email)
                        ? (object)DBNull.Value : email);

                    cmd.Parameters.AddWithValue("@Branch", branch);
                    cmd.Parameters.AddWithValue("@Semester", semester);
                    cmd.Parameters.AddWithValue("@Cgpa", cgpa);
                    cmd.Parameters.AddWithValue("@Gender",
                        ddlGender.SelectedValue);
                    cmd.Parameters.AddWithValue("@FeePaid",
                        ddlFeePaid.SelectedValue == "1");
                    cmd.Parameters.AddWithValue("@AdmissionDate",
                        admissionDate);

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();

                        lblMessage.Text =
                            "Student added successfully!";

                        lblMessage.ForeColor =
                            System.Drawing.Color.Green;

                        txtRollNo.Text = "";
                        txtFullName.Text = "";
                        txtEmail.Text = "";
                        txtBranch.Text = "";
                        txtCgpa.Text = "";
                        txtAdmissionDate.Text = "";

                        ddlSemester.SelectedIndex = 0;
                        ddlGender.SelectedIndex = 0;
                        ddlFeePaid.SelectedIndex = 0;
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text =
                            "Error: " + ex.Message;

                        lblMessage.ForeColor =
                            System.Drawing.Color.Red;
                    }
                }
            }
        }
    }
}
