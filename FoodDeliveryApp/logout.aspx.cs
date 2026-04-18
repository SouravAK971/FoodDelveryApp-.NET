using System;
using System.Web.Security;
using System.Web.UI;

namespace FoodHouse
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Sign out from Forms Authentication
            FormsAuthentication.SignOut();

            string script = @"
                <script>
                    try { localStorage.removeItem('cart_v1'); } catch(e) {}
                    window.location.replace('Login.aspx');
                </script>";

            Response.Write(script);
        }
    }
}
