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
   
    public partial class ReportsSOA : System.Web.UI.Page
    {

        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AccountNo"] == null)
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void cvDateRange_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime fromDate, toDate;
            if (!DateTime.TryParse(txtFrom.Text, out fromDate) || !DateTime.TryParse(txtTo.Text, out toDate))
            {
                args.IsValid = false;
                return;
            }
            if (fromDate > DateTime.Now || toDate > DateTime.Now)
            {
                args.IsValid = false;
                return;
            }
            if (fromDate > toDate)
            {
                args.IsValid = false;
                return;
            }
            args.IsValid = true;
        }

        protected void btnList_Click1(object sender, EventArgs e)
        {

            if (!Page.IsValid) return;

            if (Session["AccountNo"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string myAcc = Session["AccountNo"].ToString();
            DateTime fromDate = DateTime.Parse(txtFrom.Text);
            DateTime toDate = DateTime.Parse(txtTo.Text);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT Type, Date, Amount, BalanceAfter, SentTo, ReceivedFrom FROM Transactions  WHERE AccountNo = @Acc AND Date >= @From And Date <= @To ORDER BY Date ASC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Acc", myAcc);
                cmd.Parameters.AddWithValue("@From", fromDate);
                cmd.Parameters.AddWithValue("@To", toDate.AddDays(1));

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                dt.Columns.Add("Debit");
                dt.Columns.Add("Credit");

                foreach (DataRow row in dt.Rows)
                {
                    string type = row["Type"].ToString();
                    decimal amt = Convert.ToDecimal(row["Amount"]);

                    if (type == "Sent" || type == "Withdraw" || type == "W")
                    {
                        row["Debit"] = amt.ToString("N2");
                        row["Credit"] = "";
                    }
                    else if (type == "Received" || type == "Deposit" || type == "D")
                    {
                        row["Credit"] = amt.ToString("N2");
                        row["Debit"] = "";
                    }
                }

                gvSOA.DataSource = dt;
                gvSOA.DataBind();

            }

        }
    }
}