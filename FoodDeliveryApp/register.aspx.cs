using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodHouse
{
    public partial class Register : Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                ShowMessage("Passwords do not match", "error");
                return;
            }

            try
            {
                Membership.CreateUser(
                    txtEmail.Text.Trim(),   // username
                    txtPassword.Text,       // password
                    txtEmail.Text.Trim()    // email
                );

                ShowMessage("Registration successful. Please login.", "success");
            }
            catch (MembershipCreateUserException ex)
            {
                ShowMessage(ex.StatusCode.ToString(), "error");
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
