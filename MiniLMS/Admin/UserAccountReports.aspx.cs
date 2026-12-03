
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Microsoft.Reporting.WebForms;

namespace MiniLMS
{
    public partial class UserAccountReports : Page
    {
        // ==========================================
        // DATABASE CONNECTION
        // ==========================================

        private string ConnectionString
        {
            get
            {
                return ConfigurationManager
                    .ConnectionStrings["EMiniLMSConnection"]
                    .ConnectionString;
            }
        }

        // ==========================================
        // CURRENT ADMINISTRATOR
        // ==========================================

        private int AdminID
        {
            get
            {
                return Convert.ToInt32(Session["UserID"]);
            }
        }

        // ==========================================
        // PAGE LOAD
        // ==========================================

        protected void Page_Load(object sender, EventArgs e)
        {
            int userID;

            if (!int.TryParse(
                    Convert.ToString(Session["UserID"]),
                    out userID) ||
                Convert.ToString(Session["Role"]) != "Admin")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                try
                {
                    LoadPrograms();
                    LoadSummary();
                    LoadReport();
                }
                catch (Exception ex)
                {
                    ShowError(ex);
                }
            }
        }

        // ==========================================
        // EXECUTE STORED PROCEDURE
        // ==========================================

        private DataTable ExecuteProcedure(
            string procedureName,
            Action<SqlCommand> addParameters)
        {
            DataTable result = new DataTable();

            using (SqlConnection conn =
                new SqlConnection(ConnectionString))
            using (SqlCommand cmd =
                new SqlCommand(procedureName, conn))
            using (SqlDataAdapter adapter =
                new SqlDataAdapter(cmd))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                addParameters(cmd);

                adapter.Fill(result);
            }

            return result;
        }

        // ==========================================
        // GET ACCOUNT SUMMARY DATA
        // ==========================================

        private DataTable GetSummaryData()
        {
            return ExecuteProcedure(
                "dbo.EAdminUserAccountReport_Summary",
                cmd =>
                {
                    cmd.Parameters.Add(
                        "@AdminID", SqlDbType.Int
                    ).Value = AdminID;
                });
        }

        // ==========================================
        // LOAD SUMMARY CARDS
        // ==========================================

        private void LoadSummary()
        {
            DataTable data = GetSummaryData();

            if (data.Rows.Count == 0)
            {
                throw new Exception(
                    "The account summary returned no data.");
            }

            DataRow row = data.Rows[0];

            litTotalUsers.Text =
                Convert.ToString(row["TotalUsers"]);

            litTotalStudents.Text =
                Convert.ToString(row["TotalStudents"]);

            litTotalInstructors.Text =
                Convert.ToString(row["TotalInstructors"]);

            litTotalAdmins.Text =
                Convert.ToString(row["TotalAdmins"]);

            litActiveUsers.Text =
                Convert.ToString(row["ActiveUsers"]);

            litInactiveUsers.Text =
                Convert.ToString(row["InactiveUsers"]);

            litPendingApprovals.Text =
                Convert.ToString(row["PendingApprovals"]);

            litApprovedUsers.Text =
                Convert.ToString(row["ApprovedUsers"]);
        }

        // ==========================================
        // LOAD PROGRAM FILTER
        // ==========================================

        private void LoadPrograms()
        {
            DataTable data = new DataTable();

            using (SqlConnection conn =
                new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(@"
                SELECT
                    ProgramID,
                    ProgramCode
                FROM dbo.EPrograms
                ORDER BY ProgramCode;", conn))
            using (SqlDataAdapter adapter =
                new SqlDataAdapter(cmd))
            {
                adapter.Fill(data);
            }

            ddlProgram.DataSource = data;
            ddlProgram.DataTextField = "ProgramCode";
            ddlProgram.DataValueField = "ProgramID";
            ddlProgram.DataBind();

            ddlProgram.Items.Insert(
                0, new ListItem("All Programs", ""));
        }

        // ==========================================
        // GET FILTERED USER REPORT DATA
        // ==========================================

        private DataTable GetUserReportData()
        {
            return ExecuteProcedure(
                "dbo.EAdminUserAccountReport_Web",
                cmd =>
                {
                    // Current administrator
                    cmd.Parameters.Add(
                        "@AdminID", SqlDbType.Int
                    ).Value = AdminID;

                    // Search filter
                    string search = txtSearch.Text.Trim();

                    cmd.Parameters.Add(
                        "@Search", SqlDbType.NVarChar, 150
                    ).Value = string.IsNullOrWhiteSpace(search)
                        ? (object)DBNull.Value
                        : search;

                    // Role filter
                    cmd.Parameters.Add(
                        "@Role", SqlDbType.VarChar, 20
                    ).Value = string.IsNullOrEmpty(
                        ddlRole.SelectedValue)
                        ? (object)DBNull.Value
                        : ddlRole.SelectedValue;

                    // Account status filter
                    cmd.Parameters.Add(
                        "@IsActive", SqlDbType.Bit
                    ).Value = GetNullableBit(
                        ddlStatus.SelectedValue);

                    // Approval status filter
                    cmd.Parameters.Add(
                        "@IsApproved", SqlDbType.Bit
                    ).Value = GetNullableBit(
                        ddlApproval.SelectedValue);

                    // Program filter
                    int programID;

                    cmd.Parameters.Add(
                        "@ProgramID", SqlDbType.Int
                    ).Value = int.TryParse(
                        ddlProgram.SelectedValue,
                        out programID)
                        ? (object)programID
                        : DBNull.Value;
                });
        }

        // ==========================================
        // LOAD USER ACCOUNT TABLE
        // ==========================================

        private void LoadReport()
        {
            DataTable data = GetUserReportData();

            gvUsers.DataSource = data;
            gvUsers.DataBind();

            litResultCount.Text =
                data.Rows.Count.ToString();

            lblMessage.Text = "";
        }

        // ==========================================
        // CONVERT STATUS FILTER
        // ==========================================

        private object GetNullableBit(string value)
        {
            if (value == "1")
            {
                return true;
            }

            if (value == "0")
            {
                return false;
            }

            return DBNull.Value;
        }

        // ==========================================
        // SEARCH / APPLY FILTERS
        // ==========================================

        protected void btnSearch_Click(
            object sender, EventArgs e)
        {
            try
            {
                LoadReport();
            }
            catch (Exception ex)
            {
                ShowError(ex);
            }
        }

        // ==========================================
        // RESET FILTERS
        // ==========================================

        protected void btnReset_Click(
            object sender, EventArgs e)
        {
            txtSearch.Text = "";

            ddlRole.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            ddlApproval.SelectedIndex = 0;
            ddlProgram.SelectedIndex = 0;

            try
            {
                LoadReport();
            }
            catch (Exception ex)
            {
                ShowError(ex);
            }
        }

        // ==========================================
        // DOWNLOAD USER ACCOUNT REPORT PDF
        // ==========================================

        protected void btnExportPDF_Click(
            object sender, EventArgs e)
        {
            try
            {
                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT: Button clicked.");

                // ==================================
                // VERIFY ADMINISTRATOR
                // ==================================

                int adminID;

                if (!int.TryParse(
                        Convert.ToString(Session["UserID"]),
                        out adminID) ||
                    Convert.ToString(Session["Role"]) != "Admin")
                {
                    System.Diagnostics.Debug.WriteLine(
                        "PDF EXPORT: Unauthorized user.");

                    Response.Redirect(
                        "~/Account/Login.aspx",
                        false);

                    Context.ApplicationInstance
                        .CompleteRequest();

                    return;
                }

                // ==================================
                // GET ACCOUNT SUMMARY
                // ==================================

                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT: Loading summary data.");

                DataTable summaryData = GetSummaryData();

                if (summaryData.Rows.Count == 0)
                {
                    throw new Exception(
                        "The account summary returned no data.");
                }

                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT: Summary loaded. Rows: " +
                    summaryData.Rows.Count);

                // ==================================
                // GET FILTERED USER RECORDS
                // ==================================

                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT: Loading user data.");

                DataTable userData = GetUserReportData();

                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT: Users loaded. Rows: " +
                    userData.Rows.Count);

                // ==================================
                // PREPARE RDLC REPORT
                // ==================================

                byte[] pdfBytes;
    
                using (LocalReport report = new LocalReport())
                {
                    report.ReportPath = Server.MapPath(
                        "~/Reports/UserAccountReport.rdlc");

                    System.Diagnostics.Debug.WriteLine(
                        "PDF EXPORT: Report path: " +
                        report.ReportPath);

                    report.DataSources.Clear();

                    // Dataset 1: Account summary
                    report.DataSources.Add(
                        new ReportDataSource(
                            "AccountSummaryData",
                            summaryData));

                    // Dataset 2: Filtered user records
                    report.DataSources.Add(
                        new ReportDataSource(
                            "UserAccountData",
                            userData));

                    // ==================================
                    // RENDER PDF
                    // ==================================

                    System.Diagnostics.Debug.WriteLine(
                        "PDF EXPORT: Starting PDF rendering.");

                    pdfBytes = report.Render("PDF");
                }

                System.Diagnostics.Debug.WriteLine(
                    "PDF GENERATED SUCCESSFULLY - Size: " +
                    pdfBytes.Length + " bytes");

                if (pdfBytes.Length == 0)
                {
                    throw new Exception(
                        "The generated PDF is empty.");
                }

                // ==================================
                // SEND PDF TO BROWSER
                // ==================================

                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT: Sending PDF to browser.");

                Response.Clear();
                Response.ClearHeaders();

                Response.BufferOutput = true;

                Response.ContentType = "application/pdf";

                Response.AddHeader(
                    "Content-Disposition",
                    "attachment; filename=\"MiniLMS_UserAccountReport.pdf\"");

                Response.AddHeader(
                    "Content-Length",
                    pdfBytes.Length.ToString());

                Response.BinaryWrite(pdfBytes);

                // Do not call Response.Flush() or Response.End().
                // Let ASP.NET complete the request normally.
                Context.ApplicationInstance.CompleteRequest();

                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT: Response prepared.");

                return;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(
                    "PDF EXPORT ERROR: " + ex.ToString());

                ShowError(ex);
            }
        }

        // ==========================================
        // SAFE ERROR HANDLING
        // ==========================================

        private void ShowError(Exception ex)
        {
            System.Diagnostics.Trace.TraceError(
                "User Account Report error: " +
                ex.ToString());

            lblMessage.Text =
                "Unable to load or export the user " +
                "account report. Please check the " +
                "database connection and RDLC report.";
        }
    }
}
