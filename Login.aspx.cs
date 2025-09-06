using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace StudentApplication
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session.Clear();
                GenerateCaptcha(); // create captcha on first load
            }
        }

        private void GenerateCaptcha()
        {
            // Simple random 5-digit captcha
            Random rand = new Random();
            string captcha = rand.Next(10000, 99999).ToString();
            Session["Captcha"] = captcha;
            imgCaptcha.Text = captcha; // show in label
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // First check captcha
            if (Session["Captcha"] == null || txtCaptcha.Text.Trim() != Session["Captcha"].ToString())
            {
                lblError.Text = "Invalid Captcha. Try again.";
                GenerateCaptcha();
                txtPassword.Text = ""; // clear password for security
                return;
            }

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            string connStr = ConfigurationManager.ConnectionStrings["YourConnString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_ValidateUser", conn);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                SqlParameter outputParam = new SqlParameter("@IsValid", SqlDbType.Bit)
                {
                    Direction = ParameterDirection.Output
                };
                cmd.Parameters.Add(outputParam);

                conn.Open();
                cmd.ExecuteNonQuery();

                bool isValid = Convert.ToBoolean(outputParam.Value);

                if (isValid)
                {
                    Session["Username"] = username;
                    Response.Redirect("Home.aspx");
                }
                else
                {
                    lblError.Text = "Invalid Username or Password.";
                    txtPassword.Text = ""; // clear password after failure
                    GenerateCaptcha(); // regenerate on failure
                }
            }
        }

        protected void btnRefreshCaptcha_Click(object sender, EventArgs e)
        {
            GenerateCaptcha(); // regenerate captcha on refresh click
            txtPassword.Text = ""; // clear password on refresh too
        }
    }
}
