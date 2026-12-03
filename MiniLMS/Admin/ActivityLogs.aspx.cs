using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;
using Microsoft.Reporting.WebForms;
using System.Collections.Generic;

namespace MiniLMS.Admin
{
    public partial class ActivityLogs : Page
    {
        private const int PageSize = 20;
        private string ConnectionString { get { return ConfigurationManager.ConnectionStrings["EMiniLMSConnection"].ConnectionString; } }
        private int CurrentPage { get { return ViewState["ActivityLogPage"] == null ? 1 : (int)ViewState["ActivityLogPage"]; } set { ViewState["ActivityLogPage"] = value; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || !string.Equals(Convert.ToString(Session["Role"]), "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Account/Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
            if (!IsPostBack)
            {
                LoadActions();
                LoadLogs();
            }
        }

        private void LoadActions()
        {
            ddlAction.Items.Clear();
            ddlAction.Items.Add(new ListItem("All actions", ""));
            using (var connection = new SqlConnection(ConnectionString))
            using (var command = new SqlCommand("SELECT DISTINCT ActionType FROM dbo.EActivityLogs ORDER BY ActionType", connection))
            {
                connection.Open();
                using (var reader = command.ExecuteReader())
                    while (reader.Read())
                    {
                        string action = Convert.ToString(reader[0]);
                        ddlAction.Items.Add(new ListItem(action, action));
                    }
            }
        }

        private bool TryDate(string raw, out DateTime? date)
        {
            date = null;
            if (string.IsNullOrWhiteSpace(raw)) return true;
            DateTime parsed;
            if (!DateTime.TryParseExact(raw, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out parsed)) return false;
            date = parsed.Date;
            return true;
        }

        private void LoadLogs()
        {
            lblError.Text = "";
            DateTime? from, to;
            if (!TryDate(txtFrom.Text, out from) || !TryDate(txtTo.Text, out to) || (from.HasValue && to.HasValue && from > to))
            {
                lblError.Text = "Please enter a valid date range.";
                return;
            }
            string search = txtSearch.Text.Trim();
            string sql = @"
SELECT LogID, UserID, UserRole, ActionType, EntityType, EntityID, Description, OldValues, NewValues, Status, CreatedAt
FROM dbo.EActivityLogs
WHERE (@Role = '' OR UserRole = @Role)
  AND (@Action = '' OR ActionType = @Action)
  AND (@FromDate IS NULL OR CreatedAt >= @FromDate)
  AND (@ToDate IS NULL OR CreatedAt < DATEADD(day, 1, @ToDate))
  AND (@Search = '' OR Description LIKE '%' + @Search + '%' OR CONVERT(varchar(20), UserID) = @Search)
ORDER BY CreatedAt DESC, LogID DESC
OFFSET @Skip ROWS FETCH NEXT @Take ROWS ONLY;
SELECT COUNT(*) FROM dbo.EActivityLogs
WHERE (@Role = '' OR UserRole = @Role)
  AND (@Action = '' OR ActionType = @Action)
  AND (@FromDate IS NULL OR CreatedAt >= @FromDate)
  AND (@ToDate IS NULL OR CreatedAt < DATEADD(day, 1, @ToDate))
  AND (@Search = '' OR Description LIKE '%' + @Search + '%' OR CONVERT(varchar(20), UserID) = @Search);";
            try
            {
                using (var connection = new SqlConnection(ConnectionString))
                using (var command = new SqlCommand(sql, connection))
                {
                    command.Parameters.Add("@Role", SqlDbType.VarChar, 20).Value = ddlRole.SelectedValue;
                    command.Parameters.Add("@Action", SqlDbType.VarChar, 50).Value = ddlAction.SelectedValue;
                    command.Parameters.Add("@FromDate", SqlDbType.Date).Value = (object)from ?? DBNull.Value;
                    command.Parameters.Add("@ToDate", SqlDbType.Date).Value = (object)to ?? DBNull.Value;
                    command.Parameters.Add("@Search", SqlDbType.NVarChar, 100).Value = search;
                    command.Parameters.Add("@Skip", SqlDbType.Int).Value = (CurrentPage - 1) * PageSize;
                    command.Parameters.Add("@Take", SqlDbType.Int).Value = PageSize;
                    connection.Open();
                    var results = new DataSet();
                    using (var adapter = new SqlDataAdapter(command)) adapter.Fill(results);
                    var table = results.Tables[0];
                    int total = Convert.ToInt32(results.Tables[1].Rows[0][0]);
                    int pages = Math.Max(1, (total + PageSize - 1) / PageSize);
                    if (CurrentPage > pages) { CurrentPage = pages; LoadLogs(); return; }
                    gvLogs.DataSource = table;
                    gvLogs.DataBind();
                    lblCount.Text = total + " matching activities";
                    lblPage.Text = "Page " + CurrentPage + " of " + pages;
                    btnPrevious.Enabled = CurrentPage > 1;
                    btnNext.Enabled = CurrentPage < pages;
                }
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError("ActivityLogs query failed: " + ex);
                lblError.Text = "Unable to load activity logs. Check the server error log.";
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e) { CurrentPage = 1; pnlReport.Visible = false; LoadLogs(); }
        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = ""; txtFrom.Text = ""; txtTo.Text = "";
            ddlRole.SelectedIndex = 0; ddlAction.SelectedIndex = 0;
            CurrentPage = 1; LoadLogs();
        }
        protected void btnPrevious_Click(object sender, EventArgs e) { if (CurrentPage > 1) CurrentPage--; LoadLogs(); }
        protected void btnNext_Click(object sender, EventArgs e) { CurrentPage++; LoadLogs(); }

        // Reports use the same filter values as the GridView, but fetch every matching row.
        // The SQL stored procedure is read-only and intentionally excludes OldValues/NewValues.
        private DataTable GetReportData()
        {
            DateTime? from, to;
            if (!TryDate(txtFrom.Text, out from) || !TryDate(txtTo.Text, out to) ||
                (from.HasValue && to.HasValue && from.Value > to.Value))
                throw new ArgumentException("Please enter a valid date range.");

            using (var connection = new SqlConnection(ConnectionString))
            using (var command = new SqlCommand("dbo.EReports_ActivityLogs", connection))
            {
                command.CommandType = CommandType.StoredProcedure;
                command.CommandTimeout = 120;
                command.Parameters.Add("@Role", SqlDbType.VarChar, 20).Value = ddlRole.SelectedValue;
                command.Parameters.Add("@Action", SqlDbType.VarChar, 50).Value = ddlAction.SelectedValue;
                command.Parameters.Add("@FromDate", SqlDbType.Date).Value = (object)from ?? DBNull.Value;
                command.Parameters.Add("@ToDate", SqlDbType.Date).Value = (object)to ?? DBNull.Value;
                command.Parameters.Add("@Search", SqlDbType.NVarChar, 100).Value = txtSearch.Text.Trim();

                var result = new DataTable();
                using (var adapter = new SqlDataAdapter(command))
                    adapter.Fill(result);
                return result;
            }
        }

        private void PrepareReport()
        {
            DataTable rows = GetReportData();
            rvActivityLogs.Reset();
            rvActivityLogs.ProcessingMode = ProcessingMode.Local;
            rvActivityLogs.LocalReport.ReportPath =
                Server.MapPath("~/Reports/ActivityLogsReport.rdlc");
            rvActivityLogs.LocalReport.DataSources.Clear();
            rvActivityLogs.LocalReport.DataSources.Add(
                new ReportDataSource("ActivityLogsDataSet", rows));
            rvActivityLogs.LocalReport.SetParameters(new[]
            {
                new ReportParameter("FilterRole", string.IsNullOrEmpty(ddlRole.SelectedValue) ? "All" : ddlRole.SelectedValue),
                new ReportParameter("FilterAction", string.IsNullOrEmpty(ddlAction.SelectedValue) ? "All" : ddlAction.SelectedValue),
                new ReportParameter("FilterDates",
                    (string.IsNullOrWhiteSpace(txtFrom.Text) ? "Any" : txtFrom.Text) + " to " +
                    (string.IsNullOrWhiteSpace(txtTo.Text) ? "Any" : txtTo.Text)),
                new ReportParameter("RecordCount", rows.Rows.Count.ToString(CultureInfo.InvariantCulture))
            });
            rvActivityLogs.LocalReport.Refresh();
        }

        private void ExportReport(string format, string extension, string contentType)
        {
            try
            {
                PrepareReport();
                string mimeType, encoding, fileExtension;
                string[] streams;
                Warning[] warnings;
                byte[] bytes = rvActivityLogs.LocalReport.Render(
                    format, null, out mimeType, out encoding, out fileExtension,
                    out streams, out warnings);
                Response.Clear();
                Response.ContentType = contentType;
                Response.AddHeader("Content-Disposition",
                    "attachment; filename=\"MiniLMS_ActivityLogs_" +
                    DateTime.Now.ToString("yyyyMMdd_HHmmss", CultureInfo.InvariantCulture) +
                    "." + extension + "\"");
                Response.BinaryWrite(bytes);
                Response.Flush();
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("Activity Logs report export failed: " + ex);
                lblReportMessage.Text = "Unable to export the report. Check the server error log and RDLC configuration.";
            }
        }

        protected void btnPreview_Click(object sender, EventArgs e)
        {
            try
            {
                PrepareReport();
                pnlReport.Visible = true;
                lblReportMessage.Text = "";
            }
            catch (ArgumentException ex)
            {
                pnlReport.Visible = false;
                lblReportMessage.Text = Server.HtmlEncode(ex.Message);
            }
            catch (Exception ex)
            {
                pnlReport.Visible = false;
                System.Diagnostics.Trace.TraceError("Activity Logs preview failed: " + ex);
                lblReportMessage.Text = "Unable to generate the report. Check the server error log.";
            }
        }

        protected void btnPdf_Click(object sender, EventArgs e)
        {
            ExportReport("PDF", "pdf", "application/pdf");
        }

        protected void btnExcel_Click(object sender, EventArgs e)
        {
            ExportReport("EXCELOPENXML", "xlsx",
                "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        }

    }
}
