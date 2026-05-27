<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Withdraw.aspx.cs" Inherits="Final_Project__asp_net_.WebPages.Withdraw" %>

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
                         <h1>Withdraw</h1>
                         <p>Withdraw funds from your account</p>
                     </div>
                 </div>
                 <div class="deposit-content">
                     <div class="balance-section">
                         <div class="balance-info">
                             <p>Your Current Balance</p>
                             <asp:Label ID="lblBalance" runat="server" Text="₱ 0.00"></asp:Label>
                          </div>
                      </div>
                      <div class="deposit-grid">
                          <div class="deposit-container">
                                <asp:ValidationSummary ID="vs" runat="server" CssClass="summary" HeaderText="Please correct the following errors." ForeColor="Red" />
                                <div class="form-group">
                                    <label>Withdrawal Amount</label>
                                    <asp:TextBox ID="txtAmount" runat="server" placeholder="Enter Amount (e.g. 500.00)" CssClass="input-style"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvAmount" runat="server" CssClass="error-message" ControlToValidate="txtAmount" Display="Dynamic" ErrorMessage="Amount is required." />
                                    <asp:RangeValidator ID="rv" runat="server" CssClass="error-message" ControlToValidate="txtAmount" MinimumValue="100.00" MaximumValue="2000.00" Type="Double" Display="Dynamic" ErrorMessage="Withdrawal must be between 100.00 and 2,000.00." />
                                    <asp:CustomValidator ID="Ccv" runat="server" ControlToValidate="txtAmount" CssClass="error-message" OnServerValidate="cvSufficientFunds_ServerValidate" Display="Dynamic" ErrorMessage="Insufficient funds for this withdrawal." />
                                </div>
                                <asp:Button ID="btnWithdraw" runat="server" Text="Confirm Withdrawal" CssClass="btn-withdraw" OnClick="btnWithdraw_Click" />
                           </div>
                           <div class="deposit-rules-card">
                               <h2><i class="info-icon">i</i>Withdrawal Rules</h2>
                               <div class="rule-item">
                                   <span>Maximum per Transaction</span>
                                   <strong>PHP 2,000.00</strong>
                               </div>
                               <div class="rule-item">
                                   <span>Minimum per Transaction</span>
                                   <strong>PHP 100.00</strong>
                               </div>
                               <div class="rule-item warn">
                                   <span>Processing Note</span>
                                   <p>Withdrawals are processed immediately. Ensure your balance remains above 0.</p>
                              </div>
                           </div>
                       </div>
                       <div class="deposit-history-container">
                            <h2>Recent Withdrawals</h2>
                            <asp:GridView ID="gvWithdrawHistory" runat="server" AutoGenerateColumns="False" CssClass="history-grid" GridLines="None">
                                <Columns>
                                    <asp:BoundField DataField="TransactionID" HeaderText="ID" />
                                    <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="₱ {0:N2}" />
                                    <asp:BoundField DataField="Date" HeaderText="Date & Time" />
                                </Columns>
                            </asp:GridView>
                        </div>
                   </div>
              </div>
         </div>
    </form>
</body>
</html>
