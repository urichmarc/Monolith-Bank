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
    public partial class Withdraw : System.Web.UI.Page
    {
        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void cvSufficientFunds_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = true;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AccountNo"] == null)
            {
                Response.Redirect("~/WebPages/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadCurrentBalance();
                LoadWithdrawHistory();
            }
        }

        protected void btnWithdraw_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string accNo = Session["AccountNo"].ToString();
            decimal withdrawAmount = Convert.ToDecimal(txtAmount.Text);

            if (withdrawAmount % 100 != 0)
            {
                ShowError("Amount must be divisible by 100.00 (e.g., 500, 1200).");
                return;
            }

            using (SqlConnection db = new SqlConnection(connStr))
            {
                db.Open();
                SqlTransaction transaction = db.BeginTransaction();

                try
                {
                    string checkSql = "SELECT Balance FROM Users WHERE AccountNo = @Acc";
                    SqlCommand checkCmd = new SqlCommand(checkSql, db, transaction);
                    checkCmd.Parameters.AddWithValue("@Acc", accNo);
                    decimal currentBalance = Convert.ToDecimal(checkCmd.ExecuteScalar() ?? 0);

                    if (withdrawAmount > currentBalance)
                    {
                        ShowError("Withdrawal failed. Insufficient funds.");
                        transaction.Rollback();
                        return;
                    }

                    decimal newBalance = currentBalance - withdrawAmount;

                    string updateSql = "UPDATE Users SET Balance = @Balance WHERE AccountNo = @Acc";
                    SqlCommand updateCmd = new SqlCommand(updateSql, db, transaction);
                    updateCmd.Parameters.AddWithValue("@Balance", newBalance);
                    updateCmd.Parameters.AddWithValue("@Acc", accNo);
                    updateCmd.ExecuteNonQuery();

                    string historySql = "INSERT INTO Transactions (AccountNo, Type, Amount, BalanceAfter, Date) VALUES (@Acc, 'Withdraw', @Amount, @BalAfter, @Date)";
                    SqlCommand historyCmd = new SqlCommand(historySql, db, transaction);
                    historyCmd.Parameters.AddWithValue("@Acc", accNo);
                    historyCmd.Parameters.AddWithValue("@Amount", withdrawAmount);
                    historyCmd.Parameters.AddWithValue("@BalAfter", newBalance);
                    historyCmd.Parameters.AddWithValue("@Date", DateTime.Now);
                    historyCmd.ExecuteNonQuery();

                    transaction.Commit();

                    txtAmount.Text = "";
                    LoadCurrentBalance();
                    LoadWithdrawHistory();
                    ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Withdrawal successful!');", true);
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    ShowError("Withdrawal failed. Please try again.");
                }
            }
        }

        private void LoadCurrentBalance()
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {
                string sql = "SELECT Balance FROM Users WHERE AccountNo = @Acc";
                SqlCommand cmd = new SqlCommand(sql, db);
                cmd.Parameters.AddWithValue("@Acc", Session["AccountNo"].ToString());
                db.Open();
                object result = cmd.ExecuteScalar();
                decimal currentBalance = (result == null || result == DBNull.Value) ? 0 : Convert.ToDecimal(result);
                lblBalance.Text = $"₱ {currentBalance:N2}";
            }
        }

        private void LoadWithdrawHistory()
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {
                string sql = "SELECT TransactionID, Amount, Date FROM Transactions WHERE AccountNo = @Acc AND Type = 'Withdraw' ORDER BY Date DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, db);
                da.SelectCommand.Parameters.AddWithValue("@Acc", Session["AccountNo"].ToString());
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvWithdrawHistory.DataSource = dt;
                gvWithdrawHistory.DataBind();
            }
        }

        private void ShowError(string message)
        {
            CustomValidator err = new CustomValidator { IsValid = false, ErrorMessage = message };
            Page.Validators.Add(err);
        }
    }
}