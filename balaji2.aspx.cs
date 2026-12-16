using System;

namespace testfolder
{
    public partial class balaji2 : System.Web.UI.Page
    {
        protected void btnClick_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Button Clicked Successfully!";
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            lblResult.Text = "Welcome " + TextBox1.Text;
        }
        protected void btnCheck_Click(object sender, EventArgs e)
        {
            if (chkAgree.Checked == true)
            {
                lblCheckResult.Text = "Thank You! You Agreed.";
            }
            else
            {
                lblCheckResult.Text = "Please Agree to Terms and Conditions.";
            }
        }
    }
}