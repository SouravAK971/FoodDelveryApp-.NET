<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="FoodHouse.Checkout" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <script>
        window.addEventListener("pageshow", function (event) {
            if (event.persisted) {
                // Page restored from BFCache → force server check
                window.location.reload();
            }
        });
    </script>

    <meta charset="utf-8" />
    <title>FoodHouse - Checkout</title>
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/checkout.css") %>" />
    <!-- No external JS files required for server submission. Inline script below handles copying cart -->
</head>
<body>
    <div class="home-wrap">
        <header>
            <div class="header-inner">
                <div class="site-branding">
                    <h1>FoodHouse</h1>
                    <div class="tagline">Delicious food delivered fast</div>
                </div>
                <nav>
                    <a href="Index.aspx">Home</a>
                    <a href="Menu.aspx">Menu</a>
                    <a href="Cart.aspx">Cart</a>
                </nav>
            </div>
        </header>

        <main>
            <h2>Checkout</h2>

            <form id="form1" runat="server" method="post">
                <div id="register-form">

                    <asp:Panel ID="pnlMessage" runat="server" Visible="false"></asp:Panel>

                    <div class="form-group">
                        <label for="txtFullName">Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Full name" />
                    </div>

                    <div class="form-group">
                        <label for="txtPhone">Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Phone number" />
                    </div>

                    <div class="form-group">
                        <label for="txtAddress">Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="6" placeholder="Delivery address" />
                    </div>

                    <div class="form-group">
                        <label for="ddlPayment">Payment Method</label>
                        <asp:DropDownList ID="ddlPayment" runat="server" CssClass="form-control">
                            <asp:ListItem Value="COD" Selected="True">Cash on Delivery</asp:ListItem>
                            <asp:ListItem Value="UPI">UPI</asp:ListItem>
                            <asp:ListItem Value="CARD">Card (mock)</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Hidden field to receive cart JSON from localStorage -->
                    <asp:HiddenField ID="hfCartJson" runat="server" />

                    <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="btn-register" OnClick="btnPlaceOrder_Click" />

                    <div style="text-align:center; margin-top:8px; color:var(--muted); font-size:0.95rem;">
                        Or <a href="Cart.aspx">edit cart</a> before placing order
                    </div>
                </div>
            </form>

            <footer>
                © <%= DateTime.Now.Year %> FoodHouse · Demo Project
            </footer>
        </main>
    </div>

    <script type="text/javascript">
        (function () {
            var form = document.getElementById('form1');
            if (!form) return;

            form.addEventListener('submit', function (e) {
                // ensure the hidden field exists
                var hf = document.getElementById('<%= hfCartJson.ClientID %>');
                if (!hf) return;

                try {
                    var raw = localStorage.getItem('cart_v1') || '[]';
                    // ensure it's valid JSON
                    JSON.parse(raw);
                    hf.value = raw;
                } catch (err) {
                    // if corrupted, send empty cart
                    hf.value = '[]';
                }
            }, false);

        })();
    </script>
</body>
</html>
