using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using Microsoft.Reporting.WebForms;

namespace MiniLMS
{
    public static class GradeSummaryData
    {
        public const decimal PassingPercent = 75m;

        public const string ReportPath = "~/Reports/CourseGradeSummary.rdlc";
        public const string DataSetName = "GradeSummaryData";

        private static string ConnectionString
        {
            get
            {
                return ConfigurationManager
                    .ConnectionStrings["EMiniLMSConnection"]
                    .ConnectionString;
            }
        }

        private static DataTable Query(string sql, CommandType type, Action<SqlCommand> parameters)
        {
            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd = new SqlCommand(sql, conn))
            using (var adapter = new SqlDataAdapter(cmd))
            {
                cmd.CommandType = type;
                parameters(cmd);

                var result = new DataTable();
                adapter.Fill(result);
                return result;
            }
        }

        public static DataTable Load(int userID, string role, int? courseID, int? programID, int? semester)
        {
            return Query("dbo.EGradeSummary_RDLC", CommandType.StoredProcedure, cmd =>
            {
                cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = userID;
                cmd.Parameters.Add("@Role", SqlDbType.VarChar, 20).Value = role;
                cmd.Parameters.Add("@CourseID", SqlDbType.Int).Value = (object)courseID ?? DBNull.Value;
                cmd.Parameters.Add("@ProgramID", SqlDbType.Int).Value = (object)programID ?? DBNull.Value;
                cmd.Parameters.Add("@Semester", SqlDbType.Int).Value = (object)semester ?? DBNull.Value;

                SqlParameter passing = cmd.Parameters.Add("@PassingPercent", SqlDbType.Decimal);
                passing.Precision = 5;
                passing.Scale = 2;
                passing.Value = PassingPercent;
            });
        }

        public static DataTable LoadCourses(int userID, string role)
        {
            return Query(@"
                SELECT C.CourseID, C.CourseTitle
                FROM dbo.ECourses C
                JOIN dbo.EUsers V
                    ON V.UserID = @UserID
                   AND V.Role = @Role
                   AND V.IsActive = 1
                   AND V.IsApproved = 1
                WHERE V.Role = 'Admin'
                   OR (V.Role = 'Instructor' AND C.InstructorID = V.UserID)
                ORDER BY C.CourseTitle, C.CourseID",
                CommandType.Text, cmd =>
                {
                    cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = userID;
                    cmd.Parameters.Add("@Role", SqlDbType.VarChar, 20).Value = role;
                });
        }

        public static DataTable LoadPrograms()
        {
            return Query("SELECT ProgramID, ProgramCode FROM dbo.EPrograms ORDER BY ProgramCode",
                CommandType.Text, cmd => { });
        }

        public static DataTable LoadSemesters()
        {
            DataTable data = Query(@"
                SELECT DISTINCT Semester
                FROM dbo.ECourses
                WHERE Semester IS NOT NULL
                ORDER BY Semester",
                CommandType.Text, cmd => { });

            data.Columns.Add("SemesterLabel", typeof(string));

            foreach (DataRow row in data.Rows)
                row["SemesterLabel"] = SemesterLabel(row["Semester"]);

            return data;
        }

        // format: "PDF" or "EXCELOPENXML"
        public static byte[] Render(string reportFilePath, DataTable data, string format, string filterText)
        {
            using (var report = new LocalReport())
            {
                report.ReportPath = reportFilePath;
                report.DataSources.Clear();
                report.DataSources.Add(new ReportDataSource(DataSetName, data));
                report.SetParameters(new[] { new ReportParameter("FilterText", filterText ?? "") });

                return report.Render(format);
            }
        }

        public static string SemesterLabel(object value)
        {
            if (value == null || value == DBNull.Value) return "—";

            int semester;
            if (!int.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture), out semester))
                return Convert.ToString(value);

            switch (semester)
            {
                case 1: return "1st Semester";
                case 2: return "2nd Semester";
                case 3: return "Summer";
                default: return "Semester " + semester;
            }
        }

        public static string Percent(object value)
        {
            if (value == null || value == DBNull.Value) return "—";
            return Convert.ToDecimal(value).ToString("0.#", CultureInfo.InvariantCulture) + "%";
        }

        public static string PassRateCss(object value)
        {
            if (value == null || value == DBNull.Value) return "";

            decimal rate = Convert.ToDecimal(value);
            if (rate < 70m) return "gs-bad";
            if (rate < 80m) return "gs-warn";
            return "gs-good";
        }

        public static string AverageCss(object value)
        {
            if (value == null || value == DBNull.Value) return "";
            return Convert.ToDecimal(value) < PassingPercent ? "gs-bad" : "";
        }

        // Points-based: SUM(PointsEarned) / SUM(PointsPossible)
        public static decimal? OverallAverage(DataTable data)
        {
            decimal earned = 0m, possible = 0m;

            foreach (DataRow row in data.Rows)
            {
                earned += Convert.ToDecimal(row["PointsEarned"]);
                possible += Convert.ToDecimal(row["PointsPossible"]);
            }

            if (possible <= 0m) return null;
            return earned / possible * 100m;
        }

        public static decimal? OverallPassRate(DataTable data)
        {
            int passed = 0, graded = 0;

            foreach (DataRow row in data.Rows)
            {
                passed += Convert.ToInt32(row["PassCount"]);
                graded += Convert.ToInt32(row["GradedCount"]);
            }

            if (graded == 0) return null;
            return passed * 100m / graded;
        }

        public static int SumInt(DataTable data, string column)
        {
            int total = 0;
            foreach (DataRow row in data.Rows)
                total += Convert.ToInt32(row[column]);
            return total;
        }

        public static int DistinctCount(DataTable data, string column)
        {
            return data.DefaultView.ToTable(true, column).Rows.Count;
        }
    }
}