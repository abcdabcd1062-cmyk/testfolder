using System;
using System.Drawing;

namespace testfolder
{
    public partial class form2 : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                lblMessage.ForeColor = Color.Green;
                lblMessage.Text = "Registration Successful!";
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtMobile.Text = "";
            txtPassword.Text = "";
            txtConfirm.Text = "";
            lblMessage.Text = "";
        }
    }
}