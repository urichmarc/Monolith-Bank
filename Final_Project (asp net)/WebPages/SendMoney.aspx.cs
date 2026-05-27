using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Configuration;

namespace Final_Project__asp_net_.WebPages
{

    public partial class SendMoney : System.Web.UI.Page
    {
        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void cvSufficientFunds_ServerValidate(object source, ServerValidateEventArgs args)
        {
            decimal amountToSend;
            if (decimal.TryParse(txtSAmount.Text, out amountToSend))
            {
                string senderAcc = Session["AccountNo"].ToString();
                using (SqlConnection db = new SqlConnection(connStr))
                {
                    string sql = "SELECT Balance FROM Users WHERE AccountNo = @Acc";
                    SqlCommand cmd = new SqlCommand(sql, db);
                    cmd.Parameters.AddWithValue("@Acc", senderAcc);
                    db.Open();
                    decimal currentBalance = Convert.ToDecimal(cmd.ExecuteScalar());
                    args.IsValid = (currentBalance >= amountToSend);
                }
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AccountNo"] == null)
            {
                Response.Redirect("~/WebPages/Login.aspx");
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string senderAcc = Session["AccountNo"].ToString();
            string receiverAcc = txtRAcc.Text.Trim();
            decimal amount = Convert.ToDecimal(txtSAmount.Text);

            // 1. Prevent self-transfer
            if (senderAcc == receiverAcc)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('You cannot send money to your own account.');", true);
                return;
            }

            using (SqlConnection db = new SqlConnection(connStr))
            {
                db.Open();
                SqlTransaction transaction = db.BeginTransaction();
                try
                {
                    // Update: Changed readerSender to senderReader to match your logic below
                    string checkSenderSql = "SELECT Balance, TotalSent FROM Users WHERE AccountNo = @SAcc";
                    SqlCommand cmdCheckSender = new SqlCommand(checkSenderSql, db, transaction);
                    cmdCheckSender.Parameters.AddWithValue("@SAcc", senderAcc);

                    SqlDataReader senderReader = cmdCheckSender.ExecuteReader();

                    decimal senderTotalSent = 0;
                    decimal senderBalance = 0;

                    if (senderReader.Read())
                    {
                        senderTotalSent = senderReader["TotalSent"] != DBNull.Value ? Convert.ToDecimal(senderReader["TotalSent"]) : 0;
                        senderBalance = Convert.ToDecimal(senderReader["Balance"]);
                    }
                    senderReader.Close(); 

                    // Professor's Rule: 10k Daily Limit
                    if (senderTotalSent + amount > 10000)
                    {
                        throw new Exception("Transfer failed: You have exceeded your PHP 10,000 daily limit.");
                    }

                    // 2. Check Receiver Existence & 10k Balance Limit
                    string checkReceiverSql = "SELECT Balance FROM Users WHERE AccountNo = @RAcc";
                    SqlCommand cmdCheckRec = new SqlCommand(checkReceiverSql, db, transaction);
                    cmdCheckRec.Parameters.AddWithValue("@RAcc", receiverAcc);
                    object receiverResult = cmdCheckRec.ExecuteScalar();

                    if (receiverResult == null)
                    {
                        throw new Exception("Receiver account does not exist.");
                    }

                    decimal receiverBalance = Convert.ToDecimal(receiverResult);
                    if (receiverBalance + amount > 10000)
                    {
                        throw new Exception("Transfer failed: Receiver balance cannot exceed PHP 10,000.");
                    }

                    // 3. Update Sender
                    string updateSender = "UPDATE Users SET Balance = Balance - @Amt, TotalSent = ISNULL(TotalSent, 0) + @Amt WHERE AccountNo = @SAcc";
                    SqlCommand cmdUpSender = new SqlCommand(updateSender, db, transaction);
                    cmdUpSender.Parameters.AddWithValue("@Amt", amount);
                    cmdUpSender.Parameters.AddWithValue("@SAcc", senderAcc);
                    cmdUpSender.ExecuteNonQuery();

                    // 4. Update Receiver
                    string updateReceiver = "UPDATE Users SET Balance = Balance + @Amt WHERE AccountNo = @RAcc";
                    SqlCommand cmdUpRec = new SqlCommand(updateReceiver, db, transaction);
                    cmdUpRec.Parameters.AddWithValue("@Amt", amount);
                    cmdUpRec.Parameters.AddWithValue("@RAcc", receiverAcc);
                    cmdUpRec.ExecuteNonQuery();

                    // 5. Log for Sender
                    string logSender = "INSERT INTO Transactions (AccountNo, Type, Amount, BalanceAfter, Date, SentTo) VALUES (@SAcc, 'Sent', @Amt, @NewBal, GETDATE(), @RAcc)";
                    SqlCommand cmdLogSender = new SqlCommand(logSender, db, transaction);
                    cmdLogSender.Parameters.AddWithValue("@SAcc", senderAcc);
                    cmdLogSender.Parameters.AddWithValue("@Amt", amount);
                    cmdLogSender.Parameters.AddWithValue("@NewBal", senderBalance - amount);
                    cmdLogSender.Parameters.AddWithValue("@RAcc", receiverAcc);
                    cmdLogSender.ExecuteNonQuery();

                    // 6. Log for Receiver
                    string logReceiver = "INSERT INTO Transactions (AccountNo, Type, Amount, BalanceAfter, Date, ReceivedFrom) VALUES (@RAcc, 'Received', @Amt, @NewBal, GETDATE(), @SAcc)";
                    SqlCommand cmdLogRec = new SqlCommand(logReceiver, db, transaction);
                    cmdLogRec.Parameters.AddWithValue("@RAcc", receiverAcc);
                    cmdLogRec.Parameters.AddWithValue("@Amt", amount);
                    cmdLogRec.Parameters.AddWithValue("@NewBal", receiverBalance + amount);
                    cmdLogRec.Parameters.AddWithValue("@SAcc", senderAcc);
                    cmdLogRec.ExecuteNonQuery();

                    transaction.Commit();
                    Response.Redirect("Dashboard.aspx?msg=Success");
                }
                catch (Exception ex)
                {
                    if (transaction != null) transaction.Rollback();
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + ex.Message + "');", true);
                }
            }
        }
    }
}
