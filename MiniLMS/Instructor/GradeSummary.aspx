<%@ Page Title="Course Grade Summary" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GradeSummary.aspx.cs" Inherits="MiniLMS.InstructorGradeSummary" %>

<asp:Content ID="SummaryHead" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .report-page { font-family: 'Segoe UI',Arial,sans-serif; color: #243449 }
        .report-eyebrow { color: #8a9ab0; font-size: 11px; font-weight: 700; letter-spacing: 1.2px }
        .report-page h1 { font-size: 27px; color: #1e3047; margin: 9px 0 }
        .report-muted { color: #72849a; font-size: 13px; line-height: 1.7 }
        .report-card { background: white; border: 1px solid #e3eaf2; border-radius: 13px; padding: 27px 30px; margin: 20px 0 }
        .report-card h2 { color: #17375e; font-size: 19px; margin: 0 0 18px }

        .report-filters { display: grid; grid-template-columns: 2fr 1fr 1fr auto; gap: 16px; align-items: end }
        .report-field label { display: block; font-size: 13px; font-weight: 600; color: #4b5d70; margin-bottom: 7px }
        .report-select { box-sizing: border-box; width: 100%; padding: 11px 12px; border: 1px solid #dce4ed; border-radius: 8px; background: #fbfcfe; color: #243449; font-size: 14px }
        .report-select:focus { outline: none; border-color: #2563a6; box-shadow: 0 0 0 3px rgba(35,105,181,.1) }

        .report-btn { display: inline-block; background: #2563a6; color: white; border: 0; border-radius: 8px; padding: 12px 17px; font-weight: 650; cursor: pointer; min-height: 43px }
        .report-btn:hover { background: #195692 }
        .report-pdf-btn { background: #17375e }
        .report-pdf-btn:hover { background: #102a49 }
        .report-excel-btn { background: #1f7a4d }
        .report-excel-btn:hover { background: #17603c }
        .report-actions { display: flex; justify-content: flex-end; gap: 10px; margin: 12px 0 20px }
        .report-error { display: block; color: #ad4242; font-weight: 600; margin-top: 12px }

        .report-metrics { display: grid; grid-template-columns: repeat(5,minmax(0,1fr)); gap: 14px; margin: 20px 0 }
        .report-metric { background: #f4f8fd; border: 1px solid #e0eaf4; border-radius: 10px; padding: 18px }
        .report-metric small { display: block; color: #72849a; margin-bottom: 7px }
        .report-metric strong { font-size: 23px; color: #17375e }

        .report-table-wrap { overflow-x: auto }
        .report-table { width: 100%; border-collapse: collapse; font-size: 13px }
        .report-table th { text-align: left; background: #f8fafc; color: #52647a; padding: 13px; border-bottom: 1px solid #e3eaf2; white-space: nowrap }
        .report-table td { padding: 12px 13px; border-bottom: 1px solid #edf1f6; vertical-align: top }
        .report-table tr:hover td { background: #fafcff }
        .report-table .num { text-align: right; white-space: nowrap }
        .gs-module { display: block; color: #8a9ab0; font-size: 11px; margin-top: 3px }

        .gs-good { color: #1f7a4d; font-weight: 600 }
        .gs-warn { color: #b26a00; font-weight: 700; background: #fff6e5 }
        .gs-bad  { color: #ad4242; font-weight: 700; background: #fdeeee }

        @media(max-width:900px) {
            .report-filters, .report-metrics { grid-template-columns: 1fr }
            .report-card { padding: 20px }
            .report-actions { flex-direction: column }
            .report-actions .report-btn { width: 100% }
        }
    </style>
</asp:Content>

<asp:Content ID="SummaryBody" ContentPlaceHolderID="MainContent" runat="server">
    <div class="report-page">
        <span class="report-eyebrow">INSTRUCTOR PORTAL</span>
        <h1>Course Grade Summary</h1>

        <p class="report-muted">
            Class performance per assignment: submissions, averages, highest and lowest
            scores, and pass rate. Averages use graded submissions only; students who
            have not submitted are counted separately.
        </p>

        <section class="report-card">
            <h2>Filter</h2>

            <div class="report-filters">
                <div class="report-field">
                    <label for="<%= ddlCourses.ClientID %>">Course</label>
                    <asp:DropDownList ID="ddlCourses" runat="server" CssClass="report-select" />
                </div>

                <div class="report-field">
                    <label for="<%= ddlPrograms.ClientID %>">Program</label>
                    <asp:DropDownList ID="ddlPrograms" runat="server" CssClass="report-select" />
                </div>

                <div class="report-field">
                    <label for="<%= ddlSemesters.ClientID %>">Semester</label>
                    <asp:DropDownList ID="ddlSemesters" runat="server" CssClass="report-select" />
                </div>

                <asp:Button ID="btnViewReport" runat="server" Text="View Report"
                    CssClass="report-btn" CausesValidation="false"
                    OnClick="btnViewReport_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="report-error" />
        </section>

        <asp:Panel ID="pnlReport" runat="server" Visible="false" CssClass="report-card">
            <h2>Summary</h2>

            <p class="report-muted"><asp:Literal ID="litFilterText" runat="server" /></p>

            <div class="report-metrics">
                <div class="report-metric"><small>Courses</small><strong><asp:Literal ID="litCourseCount" runat="server" /></strong></div>
                <div class="report-metric"><small>Assignments</small><strong><asp:Literal ID="litAssignmentCount" runat="server" /></strong></div>
                <div class="report-metric"><small>Class average (points-based)</small><strong><asp:Literal ID="litAverage" runat="server" /></strong></div>
                <div class="report-metric"><small>Pass rate</small><strong><asp:Literal ID="litPassRate" runat="server" /></strong></div>
                <div class="report-metric"><small>Not submitted</small><strong><asp:Literal ID="litNotSubmitted" runat="server" /></strong></div>
            </div>

            <div class="report-actions">
                <asp:Button ID="btnDownloadExcel" runat="server" Text="Download Excel"
                    CssClass="report-btn report-excel-btn" CausesValidation="false"
                    OnClick="btnDownloadExcel_Click" />

                <asp:Button ID="btnDownloadPdf" runat="server" Text="Download PDF"
                    CssClass="report-btn report-pdf-btn" CausesValidation="false"
                    OnClick="btnDownloadPdf_Click" />
            </div>

            <div class="report-table-wrap">
                <asp:GridView ID="gvReport" runat="server" AutoGenerateColumns="false"
                    CssClass="report-table" GridLines="None" EmptyDataText="No assignments found.">
                    <Columns>
                        <asp:BoundField DataField="CourseTitle" HeaderText="Course" HtmlEncode="true" />

                        <asp:TemplateField HeaderText="Assignment">
                            <ItemTemplate>
                                <%# HttpUtility.HtmlEncode(Eval("AssignmentTitle")) %>
                                <span class="gs-module"><%# HttpUtility.HtmlEncode(Eval("ModuleTitle")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="DueDate" HeaderText="Due"
                            DataFormatString="{0:MMM dd, yyyy}" NullDisplayText="—" />

                        <asp:BoundField DataField="MaxScore" HeaderText="Max" DataFormatString="{0:0.##}"
                            ItemStyle-CssClass="num" HeaderStyle-CssClass="num" />

                        <asp:TemplateField HeaderText="Submitted" ItemStyle-CssClass="num" HeaderStyle-CssClass="num">
                            <ItemTemplate><%# Eval("SubmittedCount") %> / <%# Eval("EnrolledCount") %></ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="GradedCount" HeaderText="Graded"
                            ItemStyle-CssClass="num" HeaderStyle-CssClass="num" />

                        <asp:TemplateField HeaderText="Not Submitted" ItemStyle-CssClass="num" HeaderStyle-CssClass="num">
                            <ItemTemplate>
                                <span class='<%# Convert.ToInt32(Eval("NotSubmittedCount")) > 0 ? "gs-bad" : "" %>'><%# Eval("NotSubmittedCount") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="LateCount" HeaderText="Late"
                            ItemStyle-CssClass="num" HeaderStyle-CssClass="num" />

                        <asp:TemplateField HeaderText="Average" ItemStyle-CssClass="num" HeaderStyle-CssClass="num">
                            <ItemTemplate>
                                <span class='<%# MiniLMS.GradeSummaryData.AverageCss(Eval("AvgPercent")) %>'><%# MiniLMS.GradeSummaryData.Percent(Eval("AvgPercent")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="High" ItemStyle-CssClass="num" HeaderStyle-CssClass="num">
                            <ItemTemplate><%# MiniLMS.GradeSummaryData.Percent(Eval("HighPercent")) %></ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Low" ItemStyle-CssClass="num" HeaderStyle-CssClass="num">
                            <ItemTemplate><%# MiniLMS.GradeSummaryData.Percent(Eval("LowPercent")) %></ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Pass Rate" ItemStyle-CssClass="num" HeaderStyle-CssClass="num">
                            <ItemTemplate>
                                <span class='<%# MiniLMS.GradeSummaryData.PassRateCss(Eval("PassRate")) %>'><%# MiniLMS.GradeSummaryData.Percent(Eval("PassRate")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </asp:Panel>
    </div>
</asp:Content>