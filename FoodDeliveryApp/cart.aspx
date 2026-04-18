<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="FoodHouse.Cart" %>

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

        <link rel="stylesheet" href="<%= ResolveUrl("~/Content/cart-styles.css") %>" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>FoodHouse - Cart</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="home-wrap">
            <!-- HEADER -->
            <header>
                <div class="header-inner">
                    <div class="site-branding">
                        <h1>FoodHouse</h1>
                        <p class="tagline">Delicious food delivered fast</p>
                    </div>
                </div>

                <nav aria-label="Main navigation">
                    <ul>
                        <!-- convert .html → .aspx -->
                        <li><a href="index.aspx">Home</a></li>
                        <li><a href="menu.aspx">Menu</a></li>
                        <li><a href="cart.aspx" style="color: #d9534f">Cart</a></li>

                        <li style="margin-left: auto">
                            <a href="logout.aspx" id="logout"
                               style="color: #d9534f; padding: 6px 14px; border-radius: 6px;
                                      font-weight: bold; display: inline-block;">
                                Logout
                            </a>
                        </li>
                    </ul>
                </nav>
            </header>

            <!-- MAIN -->
            <main role="main">
                <h2>Your Cart</h2>

                <!-- Replace internal form with div because ASP.NET allows only one form -->
                <div id="cart-form">

                    <table class="cart-table" aria-describedby="cart-summary">
                        <caption>Your selected items</caption>

                        <thead>
                            <tr>
                                <th scope="col">Item</th>
                                <th scope="col">Qty</th>
                                <th scope="col">Price</th>
                                <th scope="col">Subtotal</th>
                                <th scope="col">Action</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr data-item-id="m2">
                                <td class="cart-item">
                                    <span class="item-name">Margherita Pizza</span>
                                    <div class="item-meta">Medium • Thin crust</div>
                                </td>

                                <td class="cart-qty">
                                    <input
                                        type="number"
                                        name="qty_m2"
                                        value="2"
                                        min="1"
                                        aria-label="Quantity for Margherita Pizza" />
                                </td>

                                <td class="cart-price" data-unit-price="12.99">₹12.99</td>

                                <td class="cart-subtotal">₹25.98</td>

                                <td class="cart-actions">
                                    <button type="button" class="remove-item" data-item-id="m2">
                                        Remove
                                    </button>
                                </td>
                            </tr>

                            <!-- add dynamically more rows via JS later -->
                        </tbody>

                        <tfoot>
                            <tr>
                                <td colspan="3" class="total-label" id="cart-summary">Total</td>
                                <td class="total-value">₹25.98</td>
                                <td></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>

                <!-- Actions -->
                <div class="cart-actions-row">
                    <button type="button" class="btn-checkout">Proceed to Checkout</button>
                    <a href="menu.aspx" class="btn-secondary">Continue Shopping</a>
                </div>
            </main>

            <!-- FOOTER -->
            <footer>
                <section aria-labelledby="contact-title">
                    <h4 id="contact-title">Contact</h4>
                    <p>Email: support@foodhouse.com</p>
                    <p>Phone: +91 99999 99999</p>
                </section>

                <small>&copy; 2025 FoodHouse</small>
            </footer>
        </div>

    </form>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

    <script src="Scripts/cart-store.js"></script>
    <script src="Scripts/cart-ui.js"></script>
    
</body>
</html>
