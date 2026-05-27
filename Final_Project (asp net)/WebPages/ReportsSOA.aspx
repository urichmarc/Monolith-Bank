<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReportsSOA.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.ReportsSOA" %>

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
                        <h1>Account Statements</h1>
                        <p>VView your account statements and transaction history.</p>
                    </div>
                </div>
                <div class="report-filter-section">
                    <div class="deposit-container">
                         <asp:ValidationSummary ID="vs" runat="server" CssClass="summary" HeaderText="Please correct the following errors." ForeColor="Red" />
                        <asp:Label ID="lblFrom" runat="server" Text="From"></asp:Label>
                        <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="input-style"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFrom" runat="server" CssClass="error-message" ControlToValidate="txtFrom" Display="Dynamic" ForeColor="Red" ErrorMessage="Start date is required." />
                        <asp:Label ID="lblTo" runat="server" Text="To"></asp:Label>
                        <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="input-style"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTo" runat="server" CssClass="error-message" ControlToValidate="txtTo" Display="Dynamic" ForeColor="Red" ErrorMessage="End date is required." />
                         <asp:CustomValidator ID="cvDateRange" runat="server" ControlToValidate="txtTo" CssClass="error-message" OnServerValidate="cvDateRange_ServerValidate" Display="Dynamic" ErrorMessage="End date must be after start date." />
                          <asp:Button ID="btnList" runat="server" Text="List Transactions" CssClass="btn-list"  OnClick="btnList_Click1" />
                    </div>
                </div>
                <div class="transaction-history">
                        <asp:GridView ID="gvSOA" runat="server" AutoGenerateColumns="False" CssClass="history-grid" Width="100%">
                            <Columns>
                                <asp:TemplateField HeaderText="Seq. #">
                                    <ItemTemplate><%# Container.DataItemIndex + 1 %>.</ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Type" HeaderText="Type" />
                                <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy}" />
                                <asp:BoundField DataField="Debit" HeaderText="Debit" />
                                <asp:BoundField DataField="Credit" HeaderText="Credit" />
                                <asp:BoundField DataField="BalanceAfter" HeaderText="Balance" DataFormatString="{0:N2}" />
                                <asp:BoundField DataField="SentTo" HeaderText="Sent To" />
                                <asp:BoundField DataField="ReceivedFrom" HeaderText="Received From" />
                           </Columns>
                      </asp:GridView>
                 </div>
            </div>
        </div>
    </form>
</body>
</html>
