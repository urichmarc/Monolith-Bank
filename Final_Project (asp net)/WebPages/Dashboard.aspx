<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.Dashboard" %>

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
                        <h1>Dashboard</h1>
                        <asp:Label ID="lblWBack" runat="server" Text=""></asp:Label>
                    </div>
                    <div class="actions">
                       <asp:LinkButton ID="lnkLogout" runat="server" CssClass="navLink" OnClick="lnkLogout_Click">Logout</asp:LinkButton>
                    </div>
                </div>
                <div class="account-overview">
                    <div class="acc-num-card">
                        <p>Account Number</p>
                        <asp:Label ID="lblAccNum" runat="server" Text=""></asp:Label>
                    </div>
                    <div class="full-name-card">
                        <p>Full Name</p>
                        <asp:Label ID="lblFName" runat="server" Text=""></asp:Label>
                    </div>
                    <div class="date-register-card">
                        <p>Date Registered</p>
                        <asp:Label ID="lblDRegister" runat="server" Text=""></asp:Label>
                    </div>
                    <div class="acc-num-card">
                        <p>Total Sent Amount</p>
                        <asp:Label ID="lblTotalSent" runat="server" Text="0.00"></asp:Label>
                    </div>
                </div>
                <div class="balance-section">
                    <div class="balance-info">
                        <p>Current Balance</p>
                          <asp:Label ID="lblBalance" runat="server" Text="" ClientIDMode="Static"></asp:Label>
                          <small>Maximum balance allowed: PHP 10,000.00</small>
                    </div>
                    <div class="acc-status">
                        <p>Status</p>
                        <asp:Label ID="lblStatus" runat="server" Text=""></asp:Label>
                    </div>
                </div>
                <div class="actions-section">
                    <div class="deposit-card">
                        <h4>Deposit</h4>
                        <p>Min: 100 - Max: 2000 per transaction</p>
                    </div>
                    <div class="withdraw-card">
                        <h4>Withdraw</h4>
                        <p>Min: 100 - Max: 2000 per transaction</p>
                     </div>
                    <div class="profile-card">
                        <h4>Profile</h4>
                         <p>Manage your account details.</p>
                    </div>
                </div>
                <div class="transaction-history" style="padding-bottom: 1rem;">
                     <h2>Notifications</h2>
                     <asp:GridView ID="gvNotifications" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="history-grid" EmptyDataText="No recent received CloudMoney.">
                         <Columns>
                             <asp:TemplateField HeaderText="Recent Activity">
                                 <ItemTemplate>
                                     <div style="padding: 10px; background: #f0fdf4; border-left: 4px solid #22c55e; border-radius: 4px;">
                                         <strong>CloudMoney Received!</strong><br />
                                         You received ₱<%# Eval("Amount", "{0:N2}") %> from Account #<%# Eval("ReceivedFrom") %> on <%# Eval("Date", "{0:MM/dd/yyyy}") %>
                                     </div>
                                 </ItemTemplate>
                             </asp:TemplateField>
                         </Columns>
                     </asp:GridView>
                 </div>
                <div class="transaction-history">
                    <h2>Transaction History</h2>
                    <asp:GridView ID="gvTransactions" runat="server" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="TransactionID" HeaderText="Transaction ID" />
                            <asp:BoundField DataField="Type" HeaderText="Type" />
                            <asp:BoundField DataField="Amount" HeaderText="Amount (₱)" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy HH:mm:ss}" />
                        </Columns>
                    </asp:GridView>
                 </div>
             </div>
        </div>
    </form>
</body>
</html>
