using FoodDeliveryApp.LoginServiceRef;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodHouse
{
    public partial class Checkout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Force authentication check
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("Login.aspx", true);
                return;
            }

            //Disable browser caching
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));

            if (!IsPostBack && Session["UserName"] != null)
            {
                txtFullName.Text = Session["UserName"].ToString();
            }
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFullName.Text) ||
                string.IsNullOrWhiteSpace(txtPhone.Text) ||
                string.IsNullOrWhiteSpace(txtAddress.Text))
            {
                ShowMessage("Please fill all required fields.", "error");
                return;
            }

            var client = new LoginServiceClient();

            try
            {
                bool success = client.PlaceOrder(
                    txtFullName.Text.Trim(),
                    txtPhone.Text.Trim(),
                    txtAddress.Text.Trim(),
                    ddlPayment.SelectedValue,
                    hfCartJson.Value
                );

                if (success)
                {
                    ShowMessage("Order placed successfully!", "success");

                    string script = @"
                        <script>
                            localStorage.removeItem('cart_v1');
                            setTimeout(function () {
                                window.location.href = 'Index.aspx';
                            }, 2000);
                        </script>";

                    ClientScript.RegisterStartupScript(
                        this.GetType(),
                        "ClearCartRedirect",
                        script
                    );
                }
                else
                {
                    ShowMessage("Order failed. Please try again.", "error");
                }
            }
            finally
            {
                try { client.Close(); } catch { client.Abort(); }
            }
        }

        private void ShowMessage(string message, string type)
        {
            pnlMessage.Visible = true;
            pnlMessage.CssClass =
                type == "success" ? "message message-success" : "message message-error";
            pnlMessage.Controls.Clear();
            pnlMessage.Controls.Add(new Literal { Text = message });
        }
    }
}

