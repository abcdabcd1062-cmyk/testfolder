using System;
using System.Drawing;

namespace testfolder
{
    public partial class form : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text.Trim();

                if (username == "admin" && password == "12345")
                {
                    lblMessage.ForeColor = Color.Green;
                    lblMessage.Text = "Login Successful!";
                }
                else
                {
                    lblMessage.ForeColor = Color.Red;
                    lblMessage.Text = "Invalid Username or Password!";
                }
            }
        }
    }
}
