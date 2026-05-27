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
    public partial class Login : System.Web.UI.Page
    {

        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AccountNo"] != null)
            {
                Response.Redirect("Dashboard.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string username = txtUName.Text.Trim();
            string password = txtPassword.Text;

            using (SqlConnection db = new SqlConnection(connStr))
            {
                string sql = "SELECT AccountNo, FirstName, Status FROM Users WHERE UserName = @UN AND Password = @PW";
                SqlCommand cmd = new SqlCommand(sql, db);
                cmd.Parameters.AddWithValue("@UN", username);
                cmd.Parameters.AddWithValue("@PW", password);

                db.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    if (reader["Status"].ToString() != "Active")
                    {
                        ShowError("This account is currently inactive.");
                        return;
                    }

                    Session["AccountNo"] = reader["AccountNo"].ToString();
                    Session["FirstName"] = reader["FirstName"].ToString();

                    Response.Redirect("~/WebPages/Dashboard.aspx");
                }
                else
                {
                    ShowError("Invalid username or password.");
                }
            }
        }

        private void ShowError(string message)
        {
            var cv = new CustomValidator
            {
                IsValid = false,
                ErrorMessage = message,
                EnableClientScript = false
            };
            Page.Validators.Add(cv);
        }
    }
}