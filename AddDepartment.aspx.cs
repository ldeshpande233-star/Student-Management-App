using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace StudentApplication
{
    public partial class AddDepartment : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["YourConnString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDepartments();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrWhiteSpace(txtDepartmentName.Text))
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("INSERT INTO Departments (DepartmentName) VALUES (@DepartmentName)", con))
                    {
                        cmd.Parameters.AddWithValue("@DepartmentName", txtDepartmentName.Text.Trim());
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                lblMessage.Text = "✅ Department added successfully!";
                txtDepartmentName.Text = "";
                BindDepartments();
            }
            else
            {
                lblMessage.Text = "⚠️ Please enter a department name.";
            }
        }

        private void BindDepartments()
        {
            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT DepartmentId, DepartmentName FROM Departments ORDER BY DepartmentId ASC";
                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    da.Fill(dt);
                }
            }

            // Add DisplayId column for serial numbers
            dt.Columns.Add("DisplayId", typeof(int));
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                dt.Rows[i]["DisplayId"] = i + 1;
            }

            gvDepartments.DataSource = dt;
            gvDepartments.DataBind();
        }

        protected void gvDepartments_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
        {
            gvDepartments.EditIndex = e.NewEditIndex;
            BindDepartments();
        }

        protected void gvDepartments_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
        {
            gvDepartments.EditIndex = -1;
            BindDepartments();
        }

        protected void gvDepartments_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
        {
            int departmentId = Convert.ToInt32(gvDepartments.DataKeys[e.RowIndex].Value);
            string departmentName = (gvDepartments.Rows[e.RowIndex].Cells[1].Controls[0] as System.Web.UI.WebControls.TextBox).Text;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("UPDATE Departments SET DepartmentName = @DepartmentName WHERE DepartmentId = @DepartmentId", con))
                {
                    cmd.Parameters.AddWithValue("@DepartmentName", departmentName);
                    cmd.Parameters.AddWithValue("@DepartmentId", departmentId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            gvDepartments.EditIndex = -1;
            BindDepartments();
            lblMessage.Text = "✅ Department updated successfully!";
        }
    }
}
