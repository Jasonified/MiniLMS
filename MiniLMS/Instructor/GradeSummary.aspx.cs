using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniLMS
{
    public partial class InstructorGradeSummary : Page
    {
        private const string ReportRole = "Instructor";

        private int CurrentUserID
        {
            get { return Convert.ToInt32(Session["UserID"]); }
        }

        private bool IsAuthorized
        {
            get
            {
                return Session["UserID"] != null &&
                       Convert.ToString(Session["Role"]) == ReportRole;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsAuthorized)
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
                LoadFilters();
        }

        private void LoadFilters()
        {
            try
            {
                ddlCourses.DataSource = GradeSummaryData.LoadCourses(CurrentUserID, ReportRole);
                ddlCourses.DataTextField = "CourseTitle";
                ddlCourses.DataValueField = "CourseID";
                ddlCourses.DataBind();
                ddlCourses.Items.Insert(0, new ListItem("All courses", ""));

                ddlPrograms.DataSource = GradeSummaryData.LoadPrograms();
                ddlPrograms.DataTextField = "ProgramCode";
                ddlPrograms.DataValueField = "ProgramID";
                ddlPrograms.DataBind();
                ddlPrograms.Items.Insert(0, new ListItem("All programs", ""));

                ddlSemesters.DataSource = GradeSummaryData.LoadSemesters();
                ddlSemesters.DataTextField = "SemesterLabel";
                ddlSemesters.DataValueField = "Semester";
                ddlSemesters.DataBind();
                ddlSemesters.Items.Insert(0, new ListItem("All semesters", ""));
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError(ex.ToString());
                lblMessage.Text = "Unable to load the report filters.";
            }
        }

        private static int? ToNullableInt(string value)
        {
            int result;
            return int.TryParse(value, out result) ? (int?)result : null;
        }

        private DataTable LoadReportData()
        {
            return GradeSummaryData.Load(
                CurrentUserID,
                ReportRole,
                ToNullableInt(ddlCourses.SelectedValue),
                ToNullableInt(ddlPrograms.SelectedValue),
                ToNullableInt(ddlSemesters.SelectedValue));
        }

        private string BuildFilterText()
        {
            return "Course: " + ddlCourses.SelectedItem.Text +
                   "   |   Program: " + ddlPrograms.SelectedItem.Text +
                   "   |   Semester: " + ddlSemesters.SelectedItem.Text +
                   "   |   Passing grade: " +
                   GradeSummaryData.PassingPercent.ToString("0.#", CultureInfo.InvariantCulture) + "%";
        }

        protected void btnViewReport_Click(object sender, EventArgs e)
        {
            pnlReport.Visible = false;
            lblMessage.Text = "";

            try
            {
                DataTable data = LoadReportData();

                if (data.Rows.Count == 0)
                {
                    lblMessage.Text = "No assignments found for the selected filters.";
                    return;
                }

                BindSummary(data);

                gvReport.DataSource = data;
                gvReport.DataBind();

                pnlReport.Visible = true;
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError(ex.ToString());
                lblMessage.Text = "Unable to load this report. Check that dbo.EGradeSummary_RDLC is installed.";
            }
        }

        private void BindSummary(DataTable data)
        {
            litFilterText.Text = HttpUtility.HtmlEncode(BuildFilterText());

            litCourseCount.Text = GradeSummaryData.DistinctCount(data, "CourseID")
                .ToString(CultureInfo.InvariantCulture);

            litAssignmentCount.Text = data.Rows.Count.ToString(CultureInfo.InvariantCulture);

            decimal? average = GradeSummaryData.OverallAverage(data);
            litAverage.Text = average.HasValue ? GradeSummaryData.Percent(average.Value) : "N/A";

            decimal? passRate = GradeSummaryData.OverallPassRate(data);
            litPassRate.Text = passRate.HasValue ? GradeSummaryData.Percent(passRate.Value) : "N/A";

            litNotSubmitted.Text = GradeSummaryData.SumInt(data, "NotSubmittedCount")
                .ToString(CultureInfo.InvariantCulture);
        }

        protected void btnDownloadPdf_Click(object sender, EventArgs e)
        {
            Export("PDF", "pdf", "application/pdf");
        }

        protected void btnDownloadExcel_Click(object sender, EventArgs e)
        {
            Export("EXCELOPENXML", "xlsx",
                "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        }

        private void Export(string format, string extension, string contentType)
        {
            lblMessage.Text = "";

            if (!IsAuthorized)
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            try
            {
                DataTable data = LoadReportData();

                if (data.Rows.Count == 0)
                {
                    lblMessage.Text = "No assignments found for the selected filters.";
                    return;
                }

                string reportPath = Server.MapPath(GradeSummaryData.ReportPath);

                if (!File.Exists(reportPath))
                {
                    lblMessage.Text = "RDLC report file not found.";
                    return;
                }

                byte[] bytes = GradeSummaryData.Render(reportPath, data, format, BuildFilterText());

                string fileName = ReportRole + "_Grade_Summary_" +
                    DateTime.Now.ToString("yyyyMMdd_HHmm", CultureInfo.InvariantCulture) +
                    "." + extension;

                Response.Clear();
                Response.Buffer = true;
                Response.ContentType = contentType;
                Response.AddHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");
                Response.BinaryWrite(bytes);
                Response.Flush();

                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError(ex.ToString());
                lblMessage.Text = "Unable to export. Check that dbo.EGradeSummary_RDLC is installed.";
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(ex.ToString());
                lblMessage.Text = "Export failed. Check the RDLC file and ReportViewer configuration.";
            }
        }
    }
}