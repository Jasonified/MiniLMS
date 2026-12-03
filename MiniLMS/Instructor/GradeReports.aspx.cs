
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Microsoft.Reporting.WebForms;

namespace MiniLMS
{
    public partial class InstructorGradeReports : Page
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

        private int InstructorID
        {
            get { return Convert.ToInt32(Session["UserID"]); }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null ||
                Convert.ToString(Session["Role"]) != "Instructor")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
                LoadCourses();
        }

        private DataTable Query(
            string sql, Action<SqlCommand> parameters)
        {
            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd = new SqlCommand(sql, conn))
            using (var adapter = new SqlDataAdapter(cmd))
            {
                parameters(cmd);
                var result = new DataTable();
                adapter.Fill(result);
                return result;
            }
        }

        private void LoadCourses()
        {
            DataTable courses = Query(@"
                SELECT C.CourseID, C.CourseTitle
                FROM dbo.ECourses C
                JOIN dbo.EUsers I ON I.UserID = C.InstructorID
                WHERE C.InstructorID = @InstructorID
                  AND I.Role = 'Instructor'
                  AND I.IsActive = 1
                  AND I.IsApproved = 1
                ORDER BY C.CourseTitle, C.CourseID",
                cmd =>
                    cmd.Parameters.Add(
                        "@InstructorID", SqlDbType.Int
                    ).Value = InstructorID);

            ddlCourses.DataSource = courses;
            ddlCourses.DataTextField = "CourseTitle";
            ddlCourses.DataValueField = "CourseID";
            ddlCourses.DataBind();

            ddlCourses.Items.Insert(
                0, new ListItem("Select a course", ""));

            ddlStudents.Items.Clear();
            ddlStudents.Items.Add(
                new ListItem("Select a student", ""));
        }

        protected void ddlCourses_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            pnlReport.Visible = false;
            lblMessage.Text = "";
            LoadStudents();
        }

        private void LoadStudents()
        {
            ddlStudents.Items.Clear();
            ddlStudents.Items.Add(
                new ListItem("Select a student", ""));

            int courseID;

            if (!int.TryParse(ddlCourses.SelectedValue, out courseID))
                return;

            DataTable students = Query(@"
                SELECT
                    U.UserID,
                    U.LastName + ', ' + U.FirstName AS StudentName
                FROM dbo.ECourseStudents CS
                JOIN dbo.ECourses C ON C.CourseID = CS.CourseID
                JOIN dbo.EUsers I ON I.UserID = C.InstructorID
                JOIN dbo.EUsers U ON U.UserID = CS.StudentID
                WHERE CS.CourseID = @CourseID
                  AND C.InstructorID = @InstructorID
                  AND I.Role = 'Instructor'
                  AND I.IsActive = 1
                  AND I.IsApproved = 1
                  AND U.Role = 'Student'
                ORDER BY U.LastName, U.FirstName, U.UserID",
                cmd =>
                {
                    cmd.Parameters.Add("@CourseID", SqlDbType.Int)
                        .Value = courseID;

                    cmd.Parameters.Add("@InstructorID", SqlDbType.Int)
                        .Value = InstructorID;
                });

            foreach (DataRow row in students.Rows)
            {
                ddlStudents.Items.Add(
                    new ListItem(
                        Convert.ToString(row["StudentName"]),
                        Convert.ToString(row["UserID"])));
            }
        }

        protected void btnViewReport_Click(
            object sender, EventArgs e)
        {
            pnlReport.Visible = false;
            lblMessage.Text = "";

            int courseID, studentID;

            if (!int.TryParse(ddlCourses.SelectedValue, out courseID) ||
                !int.TryParse(ddlStudents.SelectedValue, out studentID))
            {
                lblMessage.Text = "Please select a course and student.";
                return;
            }

            try
            {
                DataTable data;

                using (var conn = new SqlConnection(ConnectionString))
                using (var cmd = new SqlCommand(
                    "dbo.EInstructorGradeReport_Web", conn))
                using (var adapter = new SqlDataAdapter(cmd))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add("@InstructorID", SqlDbType.Int)
                        .Value = InstructorID;

                    cmd.Parameters.Add("@CourseID", SqlDbType.Int)
                        .Value = courseID;

                    cmd.Parameters.Add("@StudentID", SqlDbType.Int)
                        .Value = studentID;

                    data = new DataTable();
                    adapter.Fill(data);
                }

                DataTable authorized = Query(@"
                    SELECT
                        C.CourseTitle,
                        U.FirstName + ' ' + U.LastName AS StudentName,
                        I.FirstName + ' ' + I.LastName AS InstructorName
                    FROM dbo.ECourses C
                    JOIN dbo.EUsers I ON I.UserID = C.InstructorID
                    JOIN dbo.ECourseStudents CS ON CS.CourseID = C.CourseID
                    JOIN dbo.EUsers U ON U.UserID = CS.StudentID
                    WHERE C.CourseID = @CourseID
                      AND C.InstructorID = @InstructorID
                      AND CS.StudentID = @StudentID
                      AND I.Role = 'Instructor'
                      AND I.IsActive = 1
                      AND I.IsApproved = 1
                      AND U.Role = 'Student'",
                    cmd =>
                    {
                        cmd.Parameters.Add("@CourseID", SqlDbType.Int)
                            .Value = courseID;

                        cmd.Parameters.Add("@InstructorID", SqlDbType.Int)
                            .Value = InstructorID;

                        cmd.Parameters.Add("@StudentID", SqlDbType.Int)
                            .Value = studentID;
                    });

                if (authorized.Rows.Count == 0)
                {
                    lblMessage.Text = "You do not have access to this report.";
                    return;
                }

                DataRow info = authorized.Rows[0];

                litStudentName.Text = HttpUtility.HtmlEncode(
                    Convert.ToString(info["StudentName"]));

                litCourseName.Text = HttpUtility.HtmlEncode(
                    Convert.ToString(info["CourseTitle"]));

                litInstructorName.Text = HttpUtility.HtmlEncode(
                    Convert.ToString(info["InstructorName"]));

                decimal earned = 0m;
                decimal possible = 0m;
                int graded = 0;

                foreach (DataRow row in data.Rows)
                {
                    if (row["Grade"] == DBNull.Value)
                        continue;

                    graded++;
                    earned += Convert.ToDecimal(row["Grade"]);
                    possible += Convert.ToDecimal(row["MaxScore"]);
                }

                litGradedCount.Text =
                    graded.ToString(CultureInfo.InvariantCulture);

                litPoints.Text =
                    earned.ToString("0.##", CultureInfo.InvariantCulture)
                    + " / " +
                    possible.ToString("0.##", CultureInfo.InvariantCulture);

                litPercentage.Text = possible > 0
                    ? (earned / possible * 100m).ToString(
                        "0.##", CultureInfo.InvariantCulture) + "%"
                    : "N/A";

                gvReport.DataSource = data;
                gvReport.DataBind();

                pnlReport.Visible = true;
            }
            catch (SqlException)
            {
                lblMessage.Text =
                    "Unable to load this report. " +
                    "Check that the report procedure is installed " +
                    "and that you have access.";
            }
        }

        protected void btnDownloadPdf_Click(
            object sender, EventArgs e)
        {
            lblMessage.Text = "";

            if (Session["UserID"] == null ||
                Convert.ToString(Session["Role"]) != "Instructor")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            int courseID, studentID;

            if (!int.TryParse(ddlCourses.SelectedValue, out courseID) ||
                !int.TryParse(ddlStudents.SelectedValue, out studentID))
            {
                lblMessage.Text = "Please select a course and student.";
                return;
            }

            try
            {
                DataTable data = new DataTable();

                using (var conn = new SqlConnection(ConnectionString))
                using (var cmd = new SqlCommand(
                    "dbo.EInstructorGradeReport_RDLC", conn))
                using (var adapter = new SqlDataAdapter(cmd))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add("@InstructorID", SqlDbType.Int)
                        .Value = InstructorID;

                    cmd.Parameters.Add("@CourseID", SqlDbType.Int)
                        .Value = courseID;

                    cmd.Parameters.Add("@StudentID", SqlDbType.Int)
                        .Value = studentID;

                    adapter.Fill(data);
                }

                if (data.Rows.Count == 0)
                {
                    lblMessage.Text =
                        "No assignments are available for PDF export.";
                    pnlReport.Visible = true;
                    return;
                }

                string reportPath = Server.MapPath(
                    "~/Reports/StudentGradeReport.rdlc");

                if (!File.Exists(reportPath))
                {
                    lblMessage.Text = "RDLC report file not found.";
                    pnlReport.Visible = true;
                    return;
                }

                byte[] pdf;

                using (LocalReport report = new LocalReport())
                {
                    report.ReportPath = reportPath;
                    report.DataSources.Clear();

                    report.DataSources.Add(
                        new ReportDataSource("GradeReportData", data));

                    pdf = report.Render("PDF");
                }

                string fileName =
                    "Instructor_Grade_Report_" +
                    courseID + "_" + studentID + ".pdf";

                Response.Clear();
                Response.Buffer = true;
                Response.ContentType = "application/pdf";

                Response.AddHeader(
                    "Content-Disposition",
                    "attachment; filename=\"" + fileName + "\"");

                Response.BinaryWrite(pdf);
                Response.Flush();

                HttpContext.Current.ApplicationInstance
                    .CompleteRequest();
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError(ex.ToString());

                lblMessage.Text =
                    "Unable to export PDF. Check report permissions.";
                pnlReport.Visible = true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(ex.ToString());

                lblMessage.Text =
                    "PDF generation failed. Check the RDLC file " +
                    "and ReportViewer configuration.";
                pnlReport.Visible = true;
            }
        }
    }
}
