<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.ChangePassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../Content/MyCSS/Bank.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
         <div class="app">
              <div class="sidebar">
                  <h2>Monolith Bank</h2>
                     <div class="menu">
                         <asp:Menu ID="menuSBar" runat="server" Orientation="Vertical" StaticDisplaylevels="1">
                             <Items>
                                <asp:MenuItem Text="Home" Value="Home" NavigateUrl="~/WebPages/Dashboard.aspx" />
                                <asp:MenuItem Text="Deposit" Value="Deposit" NavigateUrl="~/WebPages/Deposit.aspx" />
                                <asp:MenuItem Text="Withdraw" Value="Withdraw" NavigateUrl="~/WebPages/Withdraw.aspx" />
                                <asp:MenuItem Text="Send Money" Value="Send Money" NavigateUrl="~/WebPages/SendMoney.aspx" />
                                <asp:MenuItem Text="Statement of Account" Value="SOA" NavigateUrl="~/WebPages/ReportsSOA.aspx" />
                                <asp:MenuItem Text="Deposits/Withdrawals" Value="DepWith" NavigateUrl="~/WebPages/ReportsDepWith.aspx" />
                                <asp:MenuItem Text="Sent/Received" Value="SentRec" NavigateUrl="~/WebPages/ReportsSentRec.aspx" />
                                <asp:MenuItem Text="Profile" Value="Profile" NavigateUrl="~/WebPages/ChangePassword.aspx" />
                             </Items>
                          </asp:Menu>
                     </div>
              </div>
             <div class="main-container">
              <div class="topbar">
                  <div class="content-box">
                      <h1>Profile</h1>
                      <p>Manage your account information</p>
                  </div>
              </div>
              <div class="profile-content">
                  <div class="profile-card-main">
                      <div class="profile-header">
                          <h3>Account Details</h3>
                      </div>
                      <div class="form-row">
                          <div class="form-group">
                             <asp:Label ID="lblFName" runat="server" Text="First Name"></asp:Label>
                             <asp:TextBox ID="txtFName" runat="server" CssClass="input-style" ReadOnly="true"></asp:TextBox>
                         </div>
                          <div class="form-group">
                             <asp:Label ID="lblMName" runat="server" Text="Middle Name"></asp:Label>
                             <asp:TextBox ID="txtMName" runat="server" CssClass="input-style" ReadOnly="true"></asp:TextBox>
                         </div>
                      </div>
                      <div class="form-group">
                         <asp:Label ID="lblLName" runat="server" Text="Last Name"></asp:Label>
                         <asp:TextBox ID="txtLName" runat="server" CssClass="input-style" ReadOnly="true"></asp:TextBox>
                     </div>
                     <div class="form-group">
                         <asp:Label ID="lblUName" runat="server" Text="UserName"></asp:Label>
                         <asp:TextBox ID="txtUName" runat="server" CssClass="input-style" ReadOnly="true"></asp:TextBox>
                     </div>
                     <div class="form-group">
                         <asp:Label ID="lblPass" runat="server" Text="Password"></asp:Label>
                         <asp:TextBox ID="txtPass" runat="server" CssClass="input-style" ReadOnly="true"></asp:TextBox>
                     </div>
                      <asp:Button ID="btnCPass" runat="server" Text="Change Password" CssClass="btn-CPass" OnClick="btnCPass_Click" />
                  </div>
              </div>
                 <asp:Panel ID="pnlChangePass" runat="server" CssClass="changePass-panel" Visible="false">
                     <div class="pass-header">
                         <h3>Security Update</h3>
                         <p>Enter your current and new password below.</p>
                     </div>
                     <asp:ValidationSummary ID="vs" runat="server" CssClass="summary" HeaderText="Please correct the following errors." ForeColor="Red" DisplayMode="BulletList" />
                     <div class="form-group">
                         <asp:Label ID="lblCPass" runat="server" Text="Current Password"></asp:Label>
                        <div class="password-wrapper">
                            <asp:TextBox ID="txtCPass" runat="server" TextMode="Password" placeholder="Current Password" CssClass="input-style"></asp:TextBox>
                            <span class="toggle-password" onclick="togglePasswordVisibility('txtCPass')">Show</span>
                        </div>
                         <asp:RequiredFieldValidator ID="rfvCPass" runat="server" CssClass="error-message" Display="Dynamic" ControlToValidate="txtCPass" ForeColor="Red"
                             ErrorMessage="Current Password is required."></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revPassword" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtCPass" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&@$!%*?&#/\.,_-])[A-Za-z\d@$!%*?&#/\.,_-]{8,}$"
                        ForeColor="Red" ErrorMessage="Invalid, Must be at least 8 characters, including uppercase, lowercase, number and special character."></asp:RegularExpressionValidator>
                     </div>

                     <div class="form-group">
                         <asp:Label ID="lblNPass" runat="server" Text="New Password"></asp:Label>
                         <div class="password-wrapper">
                            <asp:TextBox ID="txtNPass" runat="server" TextMode="Password" placeholder="New Password" CssClass="input-style"></asp:TextBox>
                            <span class="toggle-password" onclick="togglePasswordVisibility('txtNPass')">Show</span>
                        </div>
                         <asp:RequiredFieldValidator ID="rfvNPass" runat="server" CssClass="error-message" Display="Dynamic" ControlToValidate="txtNPass" ForeColor="Red"
                             ErrorMessage="New Password is required."></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revNPass" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtNPass" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&#/\.,_-])[A-Za-z\d@$!%*?&#/\.,_-]{8,}$"
                        ForeColor="Red" ErrorMessage="Invalid, Must be at least 8 characters, including uppercase, lowercase, number and special character."></asp:RegularExpressionValidator>
                     </div>

                     <div class="form-group">
                         <asp:Label ID="lblConfirmNPass" runat="server" Text="Confirm New Password"></asp:Label>
                         <div class="password-wrapper">
                            <asp:TextBox ID="txtConfirmNPass" runat="server" TextMode="Password" placeholder="Confirm Password" CssClass="input-style"></asp:TextBox>
                            <span class="toggle-password" onclick="togglePasswordVisibility('txtConfirmNPass')">Show</span>
                        </div>
                         <asp:RequiredFieldValidator ID="rfvConfirmNPass" runat="server" CssClass="error-message" Display="Dynamic" ControlToValidate="txtConfirmNPass" ForeColor="Red"
                             ErrorMessage="Confirm New Password is required."></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvConfirmNPass" runat="server" CssClass="error-message" Display="Dynamic"
                        ControlToValidate="txtConfirmNPass" ControlToCompare="txtNPass" ForeColor="Red"
                        ErrorMessage="Passwords do not match. Please try again."></asp:CompareValidator>
                     </div>

                     <div class="panel-actions">
                         <asp:Button ID="btnUpdatePass" runat="server" Text="Update Password" CssClass="btn-UpdatePass" OnClick="btnUpdatePass_Click" />
                         <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-Cancel" CausesValidation="false" OnClick="btnCancel_Click" />
                     </div>
                 </asp:Panel>
             </div>
          </div>
    </form>
    <script src="../Scripts/MyScripts/Password.js"></script>
</body>
</html>
