using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace StudentApplication
{
    public partial class AddStudent : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["YourConnString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDepartments();
            }
        }

        private void LoadDepartments()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT DepartmentId, DepartmentName FROM Departments", con);
                con.Open();
                ddlDepartment.DataSource = cmd.ExecuteReader();
                ddlDepartment.DataTextField = "DepartmentName";
                ddlDepartment.DataValueField = "DepartmentId";
                ddlDepartment.DataBind();
                ddlDepartment.Items.Insert(0, new System.Web.UI.WebControls.ListItem("", ""));
            }
        }

        protected void btnAddStudent_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        SqlCommand cmd = new SqlCommand("sp_AddStudent", con);
                        cmd.CommandType = CommandType.StoredProcedure;

                        cmd.Parameters.AddWithValue("@DepartmentId", ddlDepartment.SelectedValue);
                        cmd.Parameters.AddWithValue("@StudentUniqueId", txtStudentUniqueId.Text.Trim());
                        cmd.Parameters.AddWithValue("@FullName", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
                        cmd.Parameters.AddWithValue("DateOfBirth", txtDOB.Text);
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

                        string phone = ddlCountryCode.SelectedValue + txtPhone.Text.Trim();
                        cmd.Parameters.AddWithValue("@Phone", phone);

                        con.Open();
                        cmd.ExecuteNonQuery();

                        lblMessage.Text = "Student added successfully!";
                        lblMessage.CssClass = "success";
                    }
                }
                catch (SqlException ex)
                {
                    lblMessage.Text = ex.Message;
                    lblMessage.CssClass = "error";
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error: " + ex.Message;
                    lblMessage.CssClass = "error";
                }
            }
        }
    }
}
