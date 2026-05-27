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
    public partial class Deposit : System.Web.UI.Page
    {
        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AccountNo"] == null)
            {
                Response.Redirect("~/WebPages/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadDepositHistory();
            }
        }

        protected void btnDeposit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string accNo = Session["AccountNo"].ToString();
            decimal amount = Convert.ToDecimal(txtAmount.Text);

            if (amount % 100 != 0)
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
                    object result = checkCmd.ExecuteScalar();
                    decimal currentBalance = (result == null || result == DBNull.Value) ? 0 : Convert.ToDecimal(result);

                    if (currentBalance + amount > 10000)
                    {
                        ShowError("Deposit failed. Total balance cannot exceed PHP 10,000.00.");
                        transaction.Rollback();
                        return;
                    }

                    decimal newBalance = currentBalance + amount;

                    string updateSql = "UPDATE Users SET Balance = @NewBal WHERE AccountNo = @Acc";
                    SqlCommand updateCmd = new SqlCommand(updateSql, db, transaction);
                    updateCmd.Parameters.AddWithValue("@NewBal", newBalance);
                    updateCmd.Parameters.AddWithValue("@Acc", accNo);
                    updateCmd.ExecuteNonQuery();

                    string historySql = @"INSERT INTO Transactions (AccountNo, Type, Amount, BalanceAfter, Date) 
                                        VALUES (@Acc, 'Deposit', @Amt, @BalAfter, GETDATE())";
                    SqlCommand historyCmd = new SqlCommand(historySql, db, transaction);
                    historyCmd.Parameters.AddWithValue("@Acc", accNo);
                    historyCmd.Parameters.AddWithValue("@Amt", amount);
                    historyCmd.Parameters.AddWithValue("@BalAfter", newBalance);
                    historyCmd.ExecuteNonQuery();

                    transaction.Commit();

                    txtAmount.Text = "";
                    LoadDepositHistory();

                    ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Deposit successful!');", true);
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    ShowError("Database Error: \" + ex.Message.");
                }
            }
        }

        private void LoadDepositHistory()
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {
                string sql = "SELECT Amount, Date FROM Transactions WHERE AccountNo = @Acc AND Type = 'Deposit' ORDER BY Date DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, db);
                da.SelectCommand.Parameters.AddWithValue("@Acc", Session["AccountNo"].ToString());
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvDepositHistory.DataSource = dt;
                gvDepositHistory.DataBind();
            }
        }

        private void ShowError(string message)
        {
            CustomValidator err = new CustomValidator { IsValid = false, ErrorMessage = message };
            Page.Validators.Add(err);
        }
    }
}