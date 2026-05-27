<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registrations.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.Registrations" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../Content/MyCSS/Bank.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-card">
            <h2>Create Account</h2>
            <asp:ValidationSummary ID="vS" runat="server" CssClass="summary" 
                HeaderText="Please correct the following errors." ForeColor="Red" DisplayMode="BulletList" />
            <div class="form-row">
                <div class="form-group">
                    <asp:Label ID="lblFName" runat="server" Text="First Name"></asp:Label>
                    <asp:TextBox ID="txtFName" runat="server" placeholder="Juan" CssClass="input-style"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFName" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtFName" ForeColor="Red" ErrorMessage="First Name is required."></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revFName" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtFName" ValidationExpression="^[a-zA-Z\s]+$" ForeColor="Red" ErrorMessage="Invalid, Must be letters only."></asp:RegularExpressionValidator>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblMName" runat="server" Text="Middle Name"></asp:Label>
                    <asp:TextBox ID="txtMName" runat="server" placeholder="Optional" CssClass="input-style"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="revMName" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtMName" ValidationExpression="^[a-zA-Z\s]*$" ForeColor="Red" ErrorMessage="Invalid, Must be letters only."></asp:RegularExpressionValidator>
                </div>
            </div>
            <div class="form-group">
                <asp:Label ID="lblLName" runat="server" Text="Last Name"></asp:Label>
                <asp:TextBox ID="txtLName" runat="server" placeholder="Cruz" CssClass="input-style"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvLName" runat="server" CssClass="error-message" Display="Dynamic"
                    ControlToValidate="txtLName" ForeColor="Red" ErrorMessage="Last Name is required."></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revLName" runat="server" CssClass="error-message" Display="Dynamic"
                    ControlToValidate="txtLName" ValidationExpression="^[a-zA-Z\s]+$" ForeColor="Red" ErrorMessage="Invalid, Must be letters only."></asp:RegularExpressionValidator>
            </div>
            <div class="form-group">
                <asp:Label ID="lblUName" runat="server" Text="UserName"></asp:Label>
                <asp:TextBox ID="txtUName" runat="server" placeholder="juan_53Cruz" CssClass="input-style"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvUName" runat="server" CssClass="error-message" Display="Dynamic"
                    ControlToValidate="txtUName" ForeColor="Red" ErrorMessage="Username is required."></asp:RequiredFieldValidator>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <asp:Label ID="lblPassword" runat="server" Text="Password"></asp:Label>
                    <div class="password-wrapper">
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="input-style"></asp:TextBox>
                        <span class="toggle-password" onclick="togglePasswordVisibility('txtPassword')">Show</span>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtPassword" ForeColor="Red" ErrorMessage="Password is required."></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revPassword" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtPassword" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&#/\.,_-])[A-Za-z\d@$#!%*?&/\.,_-]{8,}$"
                        ForeColor="Red" ErrorMessage="Invalid, Must be at least 8 characters, including uppercase, lowercase, number and special character."></asp:RegularExpressionValidator>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblConfirmPassword" runat="server" Text="Confirm Password"></asp:Label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="********" CssClass="input-style"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtConfirmPassword" ForeColor="Red" ErrorMessage="Confirm Password is required."></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvConfirmPassword" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ForeColor="Red"
                        ErrorMessage="Passwords do not match. Please try again."></asp:CompareValidator>
                </div>
            </div>
            <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" CssClass="btn-Register" />
            <p>Already have an account? <asp:HyperLink ID="hlLogin" runat="server" NavigateUrl="../WebPages/Login.aspx">Login</asp:HyperLink></p>
        </div>
    </form>
    <script src="../Scripts/MyScripts/Password.js"></script>
</body>
</html>
