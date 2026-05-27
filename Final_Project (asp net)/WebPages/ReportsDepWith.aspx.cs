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
    public partial class ReportsDepWith : System.Web.UI.Page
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

        protected void btnList_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
                
            if (Session["AccountNo"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            DateTime fromDate = DateTime.Parse(txtFrom.Text);
            DateTime toDate = DateTime.Parse(txtTo.Text).AddDays(1);
            string myAcc = Session["AccountNo"].ToString();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                
                string sql = "SELECT Type, Date, Amount FROM Transactions " +
                             "WHERE AccountNo = @Acc " +
                             "AND (Type IN ('Deposit', 'Withdraw', 'D', 'W')) " +
                             "AND Date >= @From AND Date < @To " +
                             "ORDER BY Date DESC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Acc", myAcc);
                cmd.Parameters.AddWithValue("@From", fromDate);
                cmd.Parameters.AddWithValue("@To", toDate);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvDepWith.DataSource = dt;
                gvDepWith.DataBind();
            }
        }
    }
}