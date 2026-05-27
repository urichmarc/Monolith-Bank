<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Deposit.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.Deposit" %>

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
                         <h1>Deposit</h1>
                         <p>Add funds to your account</p>
                     </div>
                 </div>
                 <div class="deposit-content">
                     <div class="deposit-grid">
                         <div class="deposit-container">
                             <asp:ValidationSummary ID="vs" runat="server" CssClass="summary" HeaderText="Please correct the following errors." ForeColor="Red" DisplayMode="BulletList" />
                             <div class="form-group">
                                 <asp:Label ID="lblAmount" runat="server" Text="Amount"></asp:Label>
                                 <asp:TextBox ID="txtAmount" runat="server" placeholder="Enter Amount (e.g. 500.00)" CssClass="input-style"></asp:TextBox>
                                 <asp:RequiredFieldValidator ID="rfvAmount" runat="server" CssClass="error-message" Display="Dynamic" ControlToValidate="txtAmount" ForeColor="Red"
                                     ErrorMessage="Amount is required."></asp:RequiredFieldValidator>
                                 <asp:RangeValidator ID="rv" runat="server" CssClass="error-message" Display="Dynamic" ControlToValidate="txtAmount" ForeColor="Red" MinimumValue="100.00" MaximumValue="2000.00" Type="Double"
                                     ErrorMessage="Invalid, Deposit amount must be between 100.00 and 2,000.00."></asp:RangeValidator>
                             </div>
                             <asp:Button ID="btnDeposit" runat="server" Text="Confirm Deposit" CssClass="btn-deposit" OnClick="btnDeposit_Click" />
                         </div>
                         <div class="deposit-rules-card">
                             <h2><i class="info-icon">i</i>Deposit Rules</h2>
                             <div class="rule-item max">
                                 <span>Maximum per Transaction</span>
                                 <strong>PHP 2,000.00</strong>
                             </div>
                             <div class="rule-item min">
                                 <span>Minimum per Transaction</span>
                                 <strong>PHP 100.00</strong>
                             </div>
                             <div class="rule-item warn">
                                 <span>Balance Cap</span>
                                 <p>Total balance must not exceed PHP 10,000.00</p>
                             </div>
                         </div>
                     </div>
                     <div class="deposit-history-container">
                         <h2>Recent Deposits</h2>
                         <asp:GridView ID="gvDepositHistory" runat="server" AutoGenerateColumns="False" CssClass="history-grid" GridLines="None">
                             <Columns>
                                 <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy}" />
                                 <asp:BoundField DataField="Amount" HeaderText="Amount (PHP)" DataFormatString="{0:N2}" />
                             </Columns>
                         </asp:GridView>
                     </div>
                 </div>
             </div>
         </div>
    </form>
</body>
</html>
