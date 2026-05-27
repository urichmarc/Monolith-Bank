using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Web.Configuration;

namespace Final_Project__asp_net_.WebPages
{
    public partial class Dashboard : System.Web.UI.Page
    {

        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AccountNo"] == null)
            {

                Response.Redirect("~/WebPages/Login.aspx");
            }
            else
            {
                if (!IsPostBack)
                {
                    string accountNo = Session["AccountNo"].ToString();
                    LoadUserInfo(accountNo);
                    LoadNotifications(accountNo);
                    LoadTransactionHistory(accountNo);
                }
            }
        }

        private void LoadUserInfo(string accNo)
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {
                string sql = "SELECT FirstName, MiddleName, LastName, AccountNo, Balance, Status, DateCreated, TotalSent FROM Users WHERE AccountNo = @Acc";
                SqlCommand cmd = new SqlCommand(sql, db);
                cmd.Parameters.AddWithValue("@Acc", accNo);

                db.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    lblWBack.Text = $"Welcome back, {reader["FirstName"]}!";
                    lblAccNum.Text = $"{reader["AccountNo"]}";
                    string middle = reader["MiddleName"] != DBNull.Value ? reader["MiddleName"].ToString() : "";
                    string fullName = $"{reader["FirstName"]} {middle} {reader["LastName"]}";
                    lblFName.Text = fullName.Replace("  ", " ");

                    lblDRegister.Text = Convert.ToDateTime(reader["DateCreated"]).ToString("MMMM dd, yyyy");

                    decimal balance = Convert.ToDecimal(reader["Balance"]);
                    lblBalance.Text = "PHP " + balance.ToString("N2");

                    decimal totalSent = (reader["TotalSent"] != DBNull.Value) ? Convert.ToDecimal(reader["TotalSent"]) : 0;
                    lblTotalSent.Text = "PHP " + totalSent.ToString("N2");

                    lblStatus.Text = reader["Status"].ToString();
                }
            }
        }

        private void LoadNotifications(string accNo)
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {
                string sql = "SELECT TOP 5 Amount, ReceivedFrom, Date FROM Transactions WHERE AccountNo = @Acc AND Type = 'Received' ORDER BY Date DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, db);
                da.SelectCommand.Parameters.AddWithValue("@Acc", accNo);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvNotifications.DataSource = dt;
                gvNotifications.DataBind();
            }
        }

        private void LoadTransactionHistory(string accNo)
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {
                string sql = "SELECT TransactionID, Type, Amount, Date FROM Transactions WHERE AccountNo = @Acc ORDER BY Date DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, db);
                da.SelectCommand.Parameters.AddWithValue("@Acc", accNo);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvTransactions.DataSource = dt;
                gvTransactions.DataBind();
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Cookies.Add(new HttpCookie("ASP.NET_SessionId", ""));
            Response.Redirect("~/WebPages/Login.aspx");
        }
    }
}