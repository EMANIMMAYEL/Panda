using System;

namespace Panda
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["FirstName"] != null)
            {
                signIn.Visible = false;
                welcome.Visible = true;
                logout.Visible = true;
                username.InnerText = Session["FirstName"].ToString();
            }
            else
            {
                signIn.Visible = true;
                welcome.Visible = false;
                logout.Visible = false;
            }
        }

        protected void logoutLink_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}