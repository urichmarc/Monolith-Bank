`<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../Content/MyCSS/Bank.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
      <div class="login-card">
         <h2>Welcome Back</h2>
         <p>Enter your credentials to access your vaults.</p>
         <asp:ValidationSummary ID="vS" runat="server" CssClass="summary" 
             HeaderText="Please correct the following errors." ForeColor="Red" DisplayMode="BulletList" />
         <div class="form-group">
             <asp:Label ID="lblUName" runat="server" Text="Username"></asp:Label>
             <asp:TextBox ID="txtUName" runat="server" placeholder="juan_53Cruz" CssClass="input-style"></asp:TextBox>
             <asp:RequiredFieldValidator ID="rfvUName" runat="server" CssClass="error-message" Display="Dynamic"
                 ControlToValidate="txtUName" ForeColor="Red" ErrorMessage="Username is required."></asp:RequiredFieldValidator>
         </div>
         <div class="form-group">
             <asp:Label ID="lblPassword" runat="server" Text="Password"></asp:Label>
            <div class="password-wrapper">
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="input-style"></asp:TextBox>
                <span class="toggle-password" onclick="togglePasswordVisibility('txtPassword')">Show</span>
            </div>
             <asp:RequiredFieldValidator ID="rfvPassword" runat="server" CssClass="error-message" Display="Dynamic"
                 ControlToValidate="txtPassword" ForeColor="Red" ErrorMessage="Password is required."></asp:RequiredFieldValidator>
              <asp:RegularExpressionValidator ID="revPassword" runat="server" CssClass="error-message" Display="Dynamic"
                 ControlToValidate="txtPassword" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&#/\.,_-])[A-Za-z\d@$!%*?&#/\.,_-]{8,}$"
                 ForeColor="Red" ErrorMessage="Invalid, Must be at least 8 characters, including uppercase, lowercase, number and special character."></asp:RegularExpressionValidator>
         </div>
         <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" CssClass="btn-login" />
         <p>Don't have an account? <a href="Registrations.aspx">Sign Up</a></p>
      </div>
    </form>
    <script src="../Scripts/MyScripts/Password.js"></script>
</body>
</html>
