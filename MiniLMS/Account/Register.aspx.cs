
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Net.Mail;
using System.Web.UI.WebControls;

namespace MiniLMS.Account
{
    public partial class Register : System.Web.UI.Page
    {
        private string ConnectionString
        {
            get
            {
                return ConfigurationManager
                    .ConnectionStrings["EMiniLMSConnection"]
                    .ConnectionString;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPrograms();
            }
        }

        private void LoadPrograms()
        {
            using (SqlConnection connection =
                new SqlConnection(ConnectionString))
            using (SqlCommand command =
                new SqlCommand("dbo.EPrograms_GetActive", connection))
            {
                command.CommandType = CommandType.StoredProcedure;
                command.CommandTimeout = 15;

                DataTable table = new DataTable();

                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(command))
                {
                    adapter.Fill(table);
                }

                ddlProgram.DataSource = table;
                ddlProgram.DataTextField = "ProgramCode";
                ddlProgram.DataValueField = "ProgramID";
                ddlProgram.DataBind();

                ddlProgram.Items.Insert(
                    0, new ListItem("Select program", ""));
            }
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = Server.HtmlEncode(message);

            lblMessage.ForeColor =
                success ? Color.DarkGreen : Color.DarkRed;

            lblMessage.Style["background-color"] =
                success ? "#e7f7ee" : "#fff1f1";

            lblMessage.Style["border-color"] =
                success ? "#b8e2c9" : "#efcccc";
        }

        // Check email format.
        private bool IsValidEmail(string email)
        {
            if (string.IsNullOrWhiteSpace(email) ||
                email.Length > 50)
            {
                return false;
            }

            try
            {
                MailAddress address = new MailAddress(email);

                return string.Equals(
                    address.Address,
                    email,
                    StringComparison.OrdinalIgnoreCase);
            }
            catch (FormatException)
            {
                return false;
            }
        }

        // Check if the email is already registered.
        private bool EmailExists(string email)
        {
            using (SqlConnection connection =
                new SqlConnection(ConnectionString))
            using (SqlCommand command = new SqlCommand(
                @"SELECT TOP (1) 1
                  FROM dbo.EUsers
                  WHERE LOWER(LTRIM(RTRIM(Email))) =
                        LOWER(@Email)",
                connection))
            {
                command.CommandType = CommandType.Text;
                command.CommandTimeout = 15;

                command.Parameters.Add(
                    "@Email", SqlDbType.VarChar, 50).Value =
                    email.Trim();

                connection.Open();

                object result = command.ExecuteScalar();

                return result != null;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string firstName = txtFirstName.Text.Trim();
            string lastName = txtLastName.Text.Trim();
            string email = txtEmail.Text.Trim();

            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            int programID;
            int yearLevel;

            // Required fields
            if (firstName == "" ||
                lastName == "" ||
                email == "" ||
                password == "" ||
                confirmPassword == "" ||
                ddlProgram.SelectedValue == "" ||
                ddlYearLevel.SelectedValue == "")
            {
                ShowMessage("Please complete all fields.", false);
                return;
            }

            // Name lengths
            if (firstName.Length > 50 ||
                lastName.Length > 50)
            {
                ShowMessage(
                    "First and last names must be 50 characters or fewer.",
                    false);
                return;
            }

            // Validate email format
            if (!IsValidEmail(email))
            {
                ShowMessage(
                    "Please enter a valid email address.",
                    false);
                return;
            }

            // Validate program
            if (!int.TryParse(
                ddlProgram.SelectedValue, out programID))
            {
                ShowMessage(
                    "Please select a valid program.",
                    false);
                return;
            }

            // Validate year level
            if (!int.TryParse(
                    ddlYearLevel.SelectedValue, out yearLevel)
                || yearLevel < 1 ||
                yearLevel > 4)
            {
                ShowMessage(
                    "Please select a valid year level.",
                    false);
                return;
            }

            // Validate password length
            if (password.Length < 8 ||
                password.Length > 50)
            {
                ShowMessage(
                    "Password must be 8 to 50 characters.",
                    false);
                return;
            }

            // Confirm password
            if (password != confirmPassword)
            {
                ShowMessage(
                    "Passwords do not match.",
                    false);
                return;
            }

            try
            {
                // Check existing emails before registering.
                if (EmailExists(email))
                {
                    ShowMessage(
                        "This email address is already registered.",
                        false);
                    return;
                }

                // Create account using existing procedure.
                using (SqlConnection connection =
                    new SqlConnection(ConnectionString))
                using (SqlCommand command =
                    new SqlCommand("dbo.EUsers_WebSave", connection))
                {
                    command.CommandType =
                        CommandType.StoredProcedure;

                    // Prevent excessively long SQL waits.
                    command.CommandTimeout = 15;

                    command.Parameters.Add(
                        "@FirstName", SqlDbType.VarChar, 50).Value =
                        firstName;

                    command.Parameters.Add(
                        "@LastName", SqlDbType.VarChar, 50).Value =
                        lastName;

                    command.Parameters.Add(
                        "@Email", SqlDbType.VarChar, 50).Value =
                        email;

                    command.Parameters.Add(
                        "@Password", SqlDbType.VarChar, 50).Value =
                        password;

                    command.Parameters.Add(
                        "@ProgramID", SqlDbType.Int).Value =
                        programID;

                    command.Parameters.Add(
                        "@YearLevel", SqlDbType.Int).Value =
                        yearLevel;

                    connection.Open();
                    command.ExecuteNonQuery();
                }

                ShowMessage(
                    "Account created successfully. Please wait for admin approval.",
                    true);

                // Clear fields after successful registration.
                txtFirstName.Text = "";
                txtLastName.Text = "";
                txtEmail.Text = "";

                ddlProgram.SelectedIndex = 0;
                ddlYearLevel.SelectedIndex = 0;

                txtPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
            catch (SqlException ex)
            {
                if (ex.Number == 50002 ||
                    ex.Number == 2601 ||
                    ex.Number == 2627)
                {
                    ShowMessage(
                        "This email address is already registered.",
                        false);
                }
                else if (ex.Number == 50003)
                {
                    ShowMessage(
                        "Invalid or inactive program or year level.",
                        false);
                }
                else if (ex.Number == -2)
                {
                    System.Diagnostics.Trace.TraceError(
                        "Registration SQL timeout: {0}", ex);

                    ShowMessage(
                        "Registration is taking too long. Please check whether your account was created before trying again.",
                        false);
                }
                else
                {
                    System.Diagnostics.Trace.TraceError(
                        "Registration SQL error {0}: {1}",
                        ex.Number, ex.Message);

                    ShowMessage(
                        "Registration failed. Please contact the administrator.",
                        false);
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Registration error: {0}", ex);

                ShowMessage(
                    "Something went wrong. Please try again.",
                    false);
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Account/Login.aspx");
        }
    }
}
