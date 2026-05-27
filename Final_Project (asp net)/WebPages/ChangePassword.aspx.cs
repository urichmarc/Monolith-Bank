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
    public partial class ChangePassword : System.Web.UI.Page
    {
        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AccountNo"] == null)
            {
                Response.Redirect("~/WebPages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserDetails();
            }
        }

        private void LoadUserDetails()
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {

                string sql = "SELECT FirstName, MiddleName, LastName, Username, Password FROM Users WHERE AccountNo = @Acc";
                SqlCommand cmd = new SqlCommand(sql, db);
                cmd.Parameters.AddWithValue("@Acc", Session["AccountNo"].ToString());

                try
                {
                    db.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {

                        txtFName.Text = reader["FirstName"].ToString();
                        txtMName.Text = reader["MiddleName"].ToString();
                        txtLName.Text = reader["LastName"].ToString();
                        txtUName.Text = reader["Username"].ToString();


                        txtPass.Text = "********";
                    }
                    db.Close();
                }
                catch (Exception ex)
                {

                }
            }
        }

        protected void btnCPass_Click(object sender, EventArgs e)
        {
            pnlChangePass.Visible = true;
            btnCPass.Visible = false;
        }

        protected void btnUpdatePass_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            string accNo = Session["AccountNo"].ToString();
            string currentPass = txtCPass.Text;
            string newPass = txtNPass.Text;

            using (SqlConnection db = new SqlConnection(connStr))
            {

                string checkSql = "SELECT Password FROM Users WHERE AccountNo = @Acc";
                SqlCommand checkCmd = new SqlCommand(checkSql, db);
                checkCmd.Parameters.AddWithValue("@Acc", accNo);

                db.Open();
                string dbPassword = checkCmd.ExecuteScalar()?.ToString();

                if (dbPassword != currentPass)
                {
                    CustomValidator err = new CustomValidator();
                    err.IsValid = false;
                    err.ErrorMessage = "The current password you entered is incorrect.";
                    Page.Validators.Add(err);
                    return;
                }


                string updateSql = "UPDATE Users SET Password = @NewPass WHERE AccountNo = @Acc";
                SqlCommand updateCmd = new SqlCommand(updateSql, db);
                updateCmd.Parameters.AddWithValue("@NewPass", newPass);
                updateCmd.Parameters.AddWithValue("@Acc", accNo);

                updateCmd.ExecuteNonQuery();
                db.Close();
            }

            pnlChangePass.Visible = false;
            btnCPass.Visible = true;

            ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Password updated successfully!');", true);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlChangePass.Visible = false;
            btnCPass.Visible = true;

            txtCPass.Text = "";
            txtNPass.Text = "";
            txtConfirmNPass.Text = "";
        }
    }
}