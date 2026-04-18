<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="FoodHouse.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/login-styles.css") %>" />
    <title>FoodHouse - Login</title>

</head>
<body>
    <div class="header">
        <h1>FoodHouse</h1>
        <p>Delicious food delivered fast</p>
    </div>

    <form id="form1" runat="server">
        <div class="page">


            <div class="container">
                <h2>Login</h2>

                <asp:Panel ID="pnlMessage" runat="server" Visible="false"></asp:Panel>

                <div class="form-group">
                    <label for="txtEmail">Email:</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your email" required="required"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label for="txtPassword">Password:</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password" required="required"></asp:TextBox>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />

                <div class="register-link">
                    Don't have an account? <a href="Register.aspx">Register</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
