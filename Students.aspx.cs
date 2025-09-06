using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentApplication
{
    public partial class Students : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["YourConnString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindStudents();
        }

        private void BindStudents()
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("sp_GetStudents", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvStudents.DataSource = dt;
                    gvStudents.DataBind();
                }
            }
        }

        private DataTable GetDepartments()
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("sp_GetDepartments", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt;
                }
            }
        }

        protected string GetPhone(object phoneObj)
        {
            if (phoneObj == DBNull.Value || phoneObj == null)
                return string.Empty;

            string phone = phoneObj.ToString();
            if (phone.Contains("-"))
            {
                string[] parts = phone.Split('-');
                return parts.Length > 1 ? parts[1] : phone;
            }
            return phone;
        }

        protected void gvStudents_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvStudents.EditIndex = e.NewEditIndex;
            BindStudents();
        }

        protected void gvStudents_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvStudents.EditIndex = -1;
            BindStudents();
        }

        protected void gvStudents_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int studentId = Convert.ToInt32(gvStudents.DataKeys[e.RowIndex].Value);
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("sp_DeleteStudent", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            BindStudents();
        }

        protected void gvStudents_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvStudents.Rows[e.RowIndex];
            int studentId = Convert.ToInt32(gvStudents.DataKeys[e.RowIndex].Value);

            string uniqueId = (row.FindControl("txtStudentUniqueId") as TextBox)?.Text ?? "";
            string fullName = (row.FindControl("txtFullName") as TextBox)?.Text ?? "";
            string dobText = (row.FindControl("txtDateOfBirth") as TextBox)?.Text;
            string gender = (row.FindControl("txtGender") as DropDownList)?.SelectedValue ?? "";
            string email = (row.FindControl("txtEmail") as TextBox)?.Text ?? "";
            string phone = (row.FindControl("txtPhone") as TextBox)?.Text ?? "";

            DropDownList ddlDepartment = row.FindControl("ddlDepartment") as DropDownList;
            int departmentId = ddlDepartment != null && !string.IsNullOrEmpty(ddlDepartment.SelectedValue)
                ? Convert.ToInt32(ddlDepartment.SelectedValue)
                : 0;

            // ✅ Handle DateOfBirth safely to avoid SqlDateTime overflow
            DateTime dobValue;
            object dobParam = DBNull.Value;
            if (!string.IsNullOrEmpty(dobText) && DateTime.TryParse(dobText, out dobValue))
                dobParam = dobValue;

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("sp_UpdateStudent", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@StudentId", studentId);
                cmd.Parameters.AddWithValue("@DepartmentId", departmentId);
                cmd.Parameters.AddWithValue("@StudentUniqueId", uniqueId);
                cmd.Parameters.AddWithValue("@FullName", fullName);
                cmd.Parameters.AddWithValue("@DateOfBirth", dobParam);
                cmd.Parameters.AddWithValue("@Gender", gender);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Phone", phone);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            gvStudents.EditIndex = -1;
            BindStudents();
        }

        protected void gvStudents_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && gvStudents.EditIndex == e.Row.RowIndex)
            {
                // Bind Department dropdown
                DropDownList ddlDepartment = (DropDownList)e.Row.FindControl("ddlDepartment");
                if (ddlDepartment != null)
                {
                    ddlDepartment.DataSource = GetDepartments();
                    ddlDepartment.DataTextField = "DepartmentName";
                    ddlDepartment.DataValueField = "DepartmentId";
                    ddlDepartment.DataBind();

                    object deptIdObj = DataBinder.Eval(e.Row.DataItem, "DepartmentId");
                    if (deptIdObj != DBNull.Value)
                        ddlDepartment.SelectedValue = deptIdObj.ToString();
                }

                // Bind Gender dropdown
                DropDownList ddlGender = (DropDownList)e.Row.FindControl("txtGender");
                if (ddlGender != null)
                {
                    object genderObj = DataBinder.Eval(e.Row.DataItem, "Gender");
                    if (genderObj != DBNull.Value)
                        ddlGender.SelectedValue = genderObj.ToString();
                }
            }
        }
    }
}
