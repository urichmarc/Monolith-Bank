<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SendMoney.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.SendMoney" %>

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
                     <h1>Send Money</h1>
                     <p>Send money to other accounts</p>
                 </div>
             </div>
             <div class="deposit-content">
                 <div class="deposit-grid">
                     <div class="deposit-container">
                         <asp:ValidationSummary ID="vs" runat="server" CssClass="summary" HeaderText="Please correct the following errors." ForeColor="Red" DisplayMode="BulletList" />
                         <div class="form-group">
                             <asp:Label ID="lblSend" runat="server" Text="Receiver Account Number"></asp:Label>
                             <asp:TextBox ID="txtRAcc" runat="server" CssClass="input-style" placeholder="Enter Amount Number"></asp:TextBox>
                             <asp:RequiredFieldValidator ID="rfvRAcc" runat="server" CssClass="error-message" ControlToValidate="txtRAcc" Display="Dynamic" ForeColor="Red"
                                 ErrorMessage="Receiver account number is required."></asp:RequiredFieldValidator> 
                             <asp:RegularExpressionValidator ID="rev" runat="server" CssClass="error-message" ControlToValidate="txtRAcc" Display="Dynamic" ForeColor="Red"
                                ValidationExpression="^ACC-\d{4}-\d{6}$"  ErrorMessage="RegularExpressionValidator"></asp:RegularExpressionValidator>
                             </div>
                             <div class="form-group">
                                 <asp:Label ID="lblSAmount" runat="server" Text="Amount to Send"></asp:Label>
                                 <asp:TextBox ID="txtSAmount" runat="server" CssClass="input-style" placeholder="0.00"></asp:TextBox>
                                 <asp:RequiredFieldValidator ID="rfvSAmount" runat="server" CssClass="error-message" ControlToValidate="txtSAmount" Display="Dynamic" ForeColor="Red"
                                      ErrorMessage="Amount is required."></asp:RequiredFieldValidator>
                                 <asp:RangeValidator ID="rvSAmount" runat="server" CssClass="error-message" ControlToValidate="txtSAmount" Display="Dynamic" ForeColor="Red" MinimumValue="100.00" MaximumValue="2000.00" Type="Double"
                                      ErrorMessage="Invalid, Amount must be between 100.00 and 2,000.00."></asp:RangeValidator>
                                 <asp:CustomValidator ID="cvSufficientFunds" runat="server" ControlToValidate="txtSAmount" CssClass="error-message" OnServerValidate="cvSufficientFunds_ServerValidate" Display="Dynamic" ErrorMessage="Insufficient funds for this transaction." />
                             </div>
                         <asp:Button ID="btnSend" runat="server" Text="Confirm Transfer" CssClass="btn-deposit" OnClick="btnSend_Click" />
                         </div>
                         <div class="deposit-rules-card">
                             <h2><i class="info-icon">i</i>Transfer Rules</h2>
                             <div class="rule-item">
                                 <span>Daily Limit</span>
                                 <strong>PHP 5,000.00</strong>
                             </div>
                             <div class="rule-item warn">
                                 <p>Note: Funds are transferred instantly. Please verify the receiver's account number carefully.</p>
                             </div>
                         </div>
                     </div>
                 </div>
             </div>
        </div>
    </form>
</body>
</html>
