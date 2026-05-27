using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Final_Project__asp_net_.WebPages
{
    public partial class Registrations : System.Web.UI.Page
    {

        string connStr = WebConfigurationManager.ConnectionStrings["bankDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        private string ToTitleCaseName(string input)
        {
            if (string.IsNullOrWhiteSpace(input)) return string.Empty;

            var parts = input.Trim().Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            var ti = CultureInfo.CurrentCulture.TextInfo;
            for (int i = 0; i < parts.Length; i++)
            {
                parts[i] = ti.ToTitleCase(parts[i].ToLower());
            }
            return string.Join(" ", parts);
        }

        private bool IsUsernameExists(string username)
        {
            using (SqlConnection db = new SqlConnection(connStr))
            {
                db.Open();
                using (SqlCommand cmd = db.CreateCommand())
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.CommandText = "SELECT COUNT(*) FROM Users WHERE Username = @Username";
                    cmd.Parameters.AddWithValue("@Username", username);

                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
            }
        }

        private string GenerateAccountNo()
        {
            string year = DateTime.Now.Year.ToString();
            string random = new Random().Next(100000, 999999).ToString();
            return $"ACC-{year}-{random}";
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            // Get the User Inputs
            string firstName = txtFName.Text.Trim();
            string middleName = txtMName.Text.Trim();
            string lastName = txtLName.Text.Trim();
            string userName = txtUName.Text.Trim();

            // Convert names to Title Case
            firstName = ToTitleCaseName(firstName);
            middleName = ToTitleCaseName(middleName);
            lastName = ToTitleCaseName(lastName);

            bool backendValid = true;
            void AddError(string message)
            {
                backendValid = false;
                var cv = new CustomValidator
                {
                    IsValid = false,
                    ErrorMessage = message,
                    EnableClientScript = false
                };
                Page.Validators.Add(cv);
            }

            // Validate name characters
            var nameRegex = new Regex(@"^[A-Za-z\s'\-]+$");
            if (!string.IsNullOrEmpty(firstName) && !nameRegex.IsMatch(firstName))
                AddError("First name contains invalid characters.");
            if (!string.IsNullOrEmpty(middleName) && !nameRegex.IsMatch(middleName))
                AddError("Middle name contains invalid characters.");
            if (!string.IsNullOrEmpty(lastName) && !nameRegex.IsMatch(lastName))
                AddError("Last name contains invalid characters.");

            // Validate username characters
            var usernameRegex = new Regex(@"^[A-Za-z0-9_.-@#$%*&^]{4,100}$");
            if (!usernameRegex.IsMatch(userName))
                AddError("Username must be 4–100 characters and may include letters, numbers, special characters.");

            if (IsUsernameExists(userName))
            {
                AddError("Username already exists. Please choose another.");
            }

            if (!backendValid) return;

            try
            {
                string accountNo = GenerateAccountNo();
                string password = txtPassword.Text;

                using (SqlConnection db = new SqlConnection(connStr))
                {
                    string sql = @"INSERT INTO Users (AccountNo, FirstName, MiddleName, LastName, UserName, Password, Balance, Status, DateCreated) 
                           VALUES (@Acc, @FN, @MN, @LN, @UN, @PW, 0.00, 'Active', GETDATE())";

                    SqlCommand cmd = new SqlCommand(sql, db);
                    cmd.Parameters.AddWithValue("@Acc", accountNo);
                    cmd.Parameters.AddWithValue("@FN", firstName);
                    cmd.Parameters.AddWithValue("@MN", (object)middleName ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@LN", lastName);
                    cmd.Parameters.AddWithValue("@UN", userName);
                    cmd.Parameters.AddWithValue("@PW", password);

                    db.Open();
                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("Login.aspx?registration=success");
            }
            catch (Exception ex)
            {
                AddError("Database error: " + ex.Message);
            }
        }
    }
}