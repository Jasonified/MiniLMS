
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniLMS.Student
{
    public partial class GradeReports : Page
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
        // CURRENT STUDENT
        // ==========================================

        private int StudentID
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
            if (Session["UserID"] == null ||
                Convert.ToString(Session["Role"]) != "Student")
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadCourses();
            }
        }

        // ==========================================
        // DATABASE QUERY
        // ==========================================

        private DataTable Query(
            string sql,
            Action<SqlCommand> parameters)
        {
            using (SqlConnection conn =
                new SqlConnection(ConnectionString))
            using (SqlCommand cmd =
                new SqlCommand(sql, conn))
            using (SqlDataAdapter adapter =
                new SqlDataAdapter(cmd))
            {
                parameters(cmd);

                DataTable data = new DataTable();
                adapter.Fill(data);

                return data;
            }
        }

        // ==========================================
        // LOAD STUDENT'S ASSIGNED COURSES
        // ==========================================

        private void LoadCourses()
        {
            DataTable courses = Query(@"
                SELECT
                    C.CourseID,
                    C.CourseTitle
                FROM dbo.ECourseStudents CS
                INNER JOIN dbo.ECourses C
                    ON C.CourseID = CS.CourseID
                INNER JOIN dbo.EUsers U
                    ON U.UserID = CS.StudentID
                WHERE CS.StudentID = @StudentID
                  AND U.Role = 'Student'
                  AND U.IsActive = 1
                  AND U.IsApproved = 1
                ORDER BY C.CourseTitle, C.CourseID",
                cmd =>
                {
                    cmd.Parameters.Add(
                        "@StudentID", SqlDbType.Int
                    ).Value = StudentID;
                });

            ddlCourses.DataSource = courses;
            ddlCourses.DataTextField = "CourseTitle";
            ddlCourses.DataValueField = "CourseID";
            ddlCourses.DataBind();

            ddlCourses.Items.Insert(
                0, new ListItem("Select a course", ""));

            pnlReport.Visible = false;

            if (courses.Rows.Count == 0)
            {
                lblMessage.Text =
                    "You do not have any assigned courses yet.";
            }
            else
            {
                lblMessage.Text = "";
            }
        }

        // ==========================================
        // COURSE SELECTION CHANGED
        // ==========================================

        protected void ddlCourses_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            pnlReport.Visible = false;
            lblMessage.Text = "";
        }

        // ==========================================
        // VIEW STUDENT GRADE REPORT
        // ==========================================

        protected void btnViewReport_Click(
            object sender, EventArgs e)
        {
            pnlReport.Visible = false;
            lblMessage.Text = "";

            int courseID;

            if (!int.TryParse(
                ddlCourses.SelectedValue, out courseID))
            {
                lblMessage.Text =
                    "Please select a course first.";
                return;
            }

            try
            {
                // ==================================
                // VERIFY STUDENT'S COURSE ACCESS
                // ==================================

                DataTable authorized = Query(@"
                    SELECT
                        C.CourseTitle,
                        U.FirstName + ' ' + U.LastName
                            AS StudentName,
                        I.FirstName + ' ' + I.LastName
                            AS InstructorName
                    FROM dbo.ECourseStudents CS
                    INNER JOIN dbo.ECourses C
                        ON C.CourseID = CS.CourseID
                    INNER JOIN dbo.EUsers U
                        ON U.UserID = CS.StudentID
                    INNER JOIN dbo.EUsers I
                        ON I.UserID = C.InstructorID
                    WHERE CS.CourseID = @CourseID
                      AND CS.StudentID = @StudentID
                      AND U.Role = 'Student'
                      AND U.IsActive = 1
                      AND U.IsApproved = 1",
                    cmd =>
                    {
                        cmd.Parameters.Add(
                            "@CourseID", SqlDbType.Int
                        ).Value = courseID;

                        cmd.Parameters.Add(
                            "@StudentID", SqlDbType.Int
                        ).Value = StudentID;
                    });

                if (authorized.Rows.Count == 0)
                {
                    lblMessage.Text =
                        "You do not have access to this course report.";
                    return;
                }

                // ==================================
                // RETRIEVE STUDENT'S GRADES
                // ==================================

                DataTable grades = new DataTable();

                using (SqlConnection conn =
                    new SqlConnection(ConnectionString))
                using (SqlCommand cmd =
                    new SqlCommand(
                        "dbo.EStudentGradeReport_Web", conn))
                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(cmd))
                {
                    cmd.CommandType =
                        CommandType.StoredProcedure;

                    cmd.Parameters.Add(
                        "@CourseID", SqlDbType.Int
                    ).Value = courseID;

                    cmd.Parameters.Add(
                        "@StudentID", SqlDbType.Int
                    ).Value = StudentID;

                    cmd.Parameters.Add(
                        "@RequestingUserID", SqlDbType.Int
                    ).Value = StudentID;

                    adapter.Fill(grades);
                }

                // ==================================
                // DISPLAY REPORT INFORMATION
                // ==================================

                DataRow info = authorized.Rows[0];

                litStudentName.Text =
                    HttpUtility.HtmlEncode(
                        Convert.ToString(info["StudentName"]));

                litCourseName.Text =
                    HttpUtility.HtmlEncode(
                        Convert.ToString(info["CourseTitle"]));

                litInstructorName.Text =
                    HttpUtility.HtmlEncode(
                        Convert.ToString(info["InstructorName"]));

                // ==================================
                // CALCULATE GRADE SUMMARY
                // ==================================

                decimal earned = 0m;
                decimal possible = 0m;
                decimal totalPercentages = 0m;
                int gradedCount = 0;
                int averageCount = 0;

                foreach (DataRow row in grades.Rows)
                {
                    // Pending grades are not included.
                    // A grade of zero is still counted.
                    if (row["Grade"] == DBNull.Value)
                        continue;

                    decimal grade = Convert.ToDecimal(row["Grade"]);
                    decimal maxScore = Convert.ToDecimal(row["MaxScore"]);

                    gradedCount++;
                    earned += grade;
                    possible += maxScore;

                    // Avoid division by zero.
                    if (maxScore > 0m)
                    {
                        totalPercentages += grade / maxScore * 100m;
                        averageCount++;
                    }
                }

                litGradedCount.Text =
                    gradedCount.ToString(CultureInfo.InvariantCulture);

                litPoints.Text =
                    earned.ToString("0.##", CultureInfo.InvariantCulture)
                    + " / " +
                    possible.ToString("0.##", CultureInfo.InvariantCulture);

                // Each graded assignment contributes equally.
                litPercentage.Text = averageCount > 0
                    ? (totalPercentages / averageCount).ToString(
                        "0.##", CultureInfo.InvariantCulture) + "%"
                    : "N/A";

                // ==================================
                // DISPLAY ASSIGNMENT TABLE
                // ==================================

                gvReport.DataSource = grades;
                gvReport.DataBind();

                pnlReport.Visible = true;
            }

            // ======================================
            // SQL ERROR - TEMPORARY DEBUGGING
            // ======================================

            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Student grade report SQL error: " +
                    ex.ToString());

                lblMessage.Text =
                    "SQL Error: " +
                    Server.HtmlEncode(ex.Message);
            }

            // ======================================
            // GENERAL ERROR - TEMPORARY DEBUGGING
            // ======================================

            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Student grade report error: " +
                    ex.ToString());

                lblMessage.Text =
                    "Error: " +
                    Server.HtmlEncode(ex.Message);
            }
        }
    }
}
