using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodHouse
{
    public partial class Login : Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            bool isValid = Membership.ValidateUser(
                txtEmail.Text.Trim(),
                txtPassword.Text
            );

            if (isValid)
            {
                FormsAuthentication.RedirectFromLoginPage(
                    txtEmail.Text.Trim(), false
                );
            }
            else
            {
                ShowMessage("Invalid email or password", "error");
            }
        }

        private void ShowMessage(string message, string type)
        {
            pnlMessage.Visible = true;
            pnlMessage.Controls.Clear();
            pnlMessage.Controls.Add(new Literal { Text = message });
        }
    }
}
