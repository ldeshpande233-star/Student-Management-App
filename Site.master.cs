using System;
using System.Web.UI;

namespace StudentApplication
{
    public partial class Site : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Optional: Protect pages from unauthenticated access
            /*
            if (Session["Username"] == null && !Request.Url.AbsolutePath.EndsWith("Login.aspx"))
            {
                Response.Redirect("Login.aspx");
            }
            */
        }

        // ✅ Add this method
        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
