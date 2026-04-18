<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="FoodHouse.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/Content/register-styles.css") %>" />
    <title>FoodHouse - Register</title>
</head>
<body>
    <div class="header">
        <h1>FoodHouse</h1>
        <p>Delicious food delivered fast</p>
    </div>

    <form id="form1" runat="server">
        <div class="container">
            <h2>Register</h2>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false"></asp:Panel>

            <div class="form-group">
                <label for="txtFullName">Full Name:</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" 
                    placeholder="Enter your full name" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtEmail">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                    TextMode="Email" placeholder="Enter your email" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtPhone">Phone Number:</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" 
                    placeholder="Enter your phone number" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtPassword">Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" 
                    TextMode="Password" placeholder="Enter your password" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtConfirmPassword">Confirm Password:</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" 
                    TextMode="Password" placeholder="Confirm your password" required="required"></asp:TextBox>
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Register" 
                CssClass="btn-register" OnClick="btnRegister_Click" />

            <div class="login-link">
                Already have an account? <a href="Login.aspx">Login</a>
            </div>
        </div>
    </form>
</body>
</html>