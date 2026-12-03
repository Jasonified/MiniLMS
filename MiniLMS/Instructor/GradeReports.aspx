<%@ Page Title="Student Grade Reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GradeReports.aspx.cs" Inherits="MiniLMS.InstructorGradeReports" %>

<asp:Content ID="ReportHead" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .report-page {
            font-family: 'Segoe UI',Arial,sans-serif;
            color: #243449
        }

        .report-eyebrow {
            color: #8a9ab0;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.2px
        }

        .report-page h1 {
            font-size: 27px;
            color: #1e3047;
            margin: 9px 0
        }

        .report-muted {
            color: #72849a;
            font-size: 13px;
            line-height: 1.7
        }

        .report-card {
            background: white;
            border: 1px solid #e3eaf2;
            border-radius: 13px;
            padding: 27px 30px;
            margin: 20px 0
        }

            .report-card h2 {
                color: #17375e;
                font-size: 19px;
                margin: 0 0 18px
            }

        .report-filters {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 16px;
            align-items: end
        }

        .report-field label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #4b5d70;
            margin-bottom: 7px
        }

        .report-search {
            box-sizing: border-box;
            width: 100%;
            padding: 11px 12px 11px 37px;
            border: 1px solid #dce4ed;
            border-radius: 8px;
            background: #fbfcfe;
            color: #243449;
            font-size: 14px;
            margin-bottom: 8px
        }

            .report-search:focus {
                outline: none;
                border-color: #2563a6;
                box-shadow: 0 0 0 3px rgba(35,105,181,.1)
            }

        .report-search-wrap {
            position: relative
        }

            .report-search-wrap:before {
                content: '⌕';
                position: absolute;
                left: 13px;
                top: 7px;
                color: #72849a;
                font-size: 23px;
                pointer-events: none
            }

        .report-suggestions {
            display: none;
            position: absolute;
            top: calc(100% - 8px);
            left: 0;
            right: 0;
            z-index: 40;
            max-height: 230px;
            overflow-y: auto;
            background: #fff;
            border: 1px solid #dce4ed;
            border-radius: 9px;
            box-shadow: 0 10px 25px rgba(16,46,80,.15);
            padding: 5px
        }

        .report-suggestion {
            display: block;
            width: 100%;
            text-align: left;
            padding: 11px 12px;
            border: 0;
            border-radius: 6px;
            background: white;
            color: #243449;
            font: 13px 'Segoe UI',Arial,sans-serif;
            cursor: pointer
        }

            .report-suggestion:hover, .report-suggestion.active {
                background: #eaf2fb;
                color: #17375e
            }

        .report-suggestion-empty {
            padding: 11px 12px;
            color: #72849a;
            font-size: 13px
        }

        .report-native-select {
            position: absolute !important;
            width: 1px !important;
            height: 1px !important;
            opacity: 0 !important;
            pointer-events: none !important;
            overflow: hidden !important
        }

        .report-search-hint {
            display: block;
            color: #72849a;
            font-size: 11px;
            margin-top: 5px
        }

        .report-btn {
            display: inline-block;
            background: #2563a6;
            color: white;
            border: 0;
            border-radius: 8px;
            padding: 12px 17px;
            font-weight: 650;
            cursor: pointer
        }

        .report-filters > .report-btn {
            align-self: start;
            margin-top: 27px;
            min-height: 43px
        }

        .report-btn:hover {
            background: #195692
        }

        .report-pdf-btn {
            background: #17375e
        }

            .report-pdf-btn:hover {
                background: #102a49
            }

        .report-actions {
            display: flex;
            justify-content: flex-end;
            margin: 12px 0 20px
        }

        .report-error {
            color: #ad4242;
            font-weight: 600
        }

        .report-metrics {
            display: grid;
            grid-template-columns: repeat(3,minmax(0,1fr));
            gap: 14px;
            margin: 20px 0
        }

        .report-metric {
            background: #f4f8fd;
            border: 1px solid #e0eaf4;
            border-radius: 10px;
            padding: 18px
        }

            .report-metric small {
                display: block;
                color: #72849a;
                margin-bottom: 7px
            }

            .report-metric strong {
                font-size: 23px;
                color: #17375e
            }

        .report-table-wrap {
            overflow-x: auto
        }

        .report-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px
        }

            .report-table th {
                text-align: left;
                background: #f8fafc;
                color: #52647a;
                padding: 13px;
                border-bottom: 1px solid #e3eaf2;
                white-space: nowrap
            }

            .report-table td {
                padding: 14px 13px;
                border-bottom: 1px solid #edf1f6;
                vertical-align: top
            }

            .report-table tr:hover td {
                background: #fafcff
            }

        @media(max-width:760px) {
            .report-filters, .report-metrics {
                grid-template-columns: 1fr
            }

                .report-filters > .report-btn {
                    margin-top: 0;
                    width: 100%
                }

            .report-card {
                padding: 20px
            }

            .report-actions {
                justify-content: stretch
            }

                .report-actions .report-btn {
                    width: 100%
                }
        }
    </style>
</asp:Content>

<asp:Content ID="ReportBody" ContentPlaceHolderID="MainContent" runat="server">
    <div class="report-page">
        <span class="report-eyebrow">INSTRUCTOR PORTAL</span>
        <h1>Student Grade Reports</h1>

        <p class="report-muted">
            Review assignment grades and feedback for students in your assigned courses.
        This is an assignment performance report, not an official final grade.
        </p>

        <section class="report-card">
            <h2>Choose a student</h2>

            <div class="report-filters">
                <div class="report-field">
                    <label for="courseSearch">Course</label>
                    <div class="report-search-wrap">
                        <input type="search" id="courseSearch" class="report-search"
                            placeholder="Type a course ID or title..."
                            autocomplete="off" role="combobox"
                            aria-autocomplete="list" aria-expanded="false"
                            aria-controls="courseSuggestions" />

                        <div id="courseSuggestions" class="report-suggestions"
                            role="listbox">
                        </div>

                        <asp:DropDownList ID="ddlCourses" runat="server"
                            CssClass="report-native-select"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="ddlCourses_SelectedIndexChanged" />
                    </div>
                    <small class="report-search-hint">Type to narrow the list, then choose a course.
                    </small>
                </div>

                <div class="report-field">
                    <label for="studentSearch">Student</label>
                    <div class="report-search-wrap">
                        <input type="search" id="studentSearch" class="report-search"
                            placeholder="Type a student name or ID..."
                            autocomplete="off" role="combobox"
                            aria-autocomplete="list" aria-expanded="false"
                            aria-controls="studentSuggestions" />

                        <div id="studentSuggestions" class="report-suggestions"
                            role="listbox">
                        </div>

                        <asp:DropDownList ID="ddlStudents" runat="server"
                            CssClass="report-native-select" />
                    </div>
                    <small class="report-search-hint">Type to narrow the list, then choose a student.
                    </small>
                </div>

                <asp:Button ID="btnViewReport" runat="server"
                    Text="View Report"
                    CssClass="report-btn"
                    CausesValidation="false"
                    OnClick="btnViewReport_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server"
                CssClass="report-error" />
        </section>

        <asp:Panel ID="pnlReport" runat="server"
            Visible="false" CssClass="report-card">

            <h2>
                <asp:Literal ID="litStudentName" runat="server" /></h2>

            <p class="report-muted">
                <strong>Course:</strong>
                <asp:Literal ID="litCourseName" runat="server" />
                |
            <strong>Instructor:</strong>
                <asp:Literal ID="litInstructorName" runat="server" />
            </p>

            <div class="report-metrics">
                <div class="report-metric">
                    <small>Graded assignments</small>
                    <strong>
                        <asp:Literal ID="litGradedCount" runat="server" /></strong>
                </div>

                <div class="report-metric">
                    <small>Earned / graded possible points</small>
                    <strong>
                        <asp:Literal ID="litPoints" runat="server" /></strong>
                </div>

                <div class="report-metric">
                    <small>Graded percentage</small>
                    <strong>
                        <asp:Literal ID="litPercentage" runat="server" /></strong>
                </div>
            </div>

            <div class="report-actions">
                <asp:Button ID="btnDownloadPdf" runat="server"
                    Text="Download PDF"
                    CssClass="report-btn report-pdf-btn"
                    CausesValidation="false"
                    OnClick="btnDownloadPdf_Click" />
            </div>

            <div class="report-table-wrap">
                <asp:GridView ID="gvReport" runat="server"
                    AutoGenerateColumns="false"
                    CssClass="report-table"
                    GridLines="None"
                    EmptyDataText="No assignments found.">
                    <Columns>
                        <asp:BoundField DataField="ModuleTitle"
                            HeaderText="Module" HtmlEncode="true" />

                        <asp:BoundField DataField="AssignmentTitle"
                            HeaderText="Assignment" HtmlEncode="true" />

                        <asp:BoundField DataField="MaxScore"
                            HeaderText="Max Points"
                            DataFormatString="{0:0.##}" />

                        <asp:TemplateField HeaderText="Grade">
                            <ItemTemplate>
                                <%# Eval("Grade") == DBNull.Value
                                ? "Pending"
                                : String.Format("{0:0.##}", Eval("Grade")) %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="SubmissionStatus"
                            HeaderText="Status" HtmlEncode="true" />

                        <asp:BoundField DataField="SubmittedAt"
                            HeaderText="Submitted"
                            DataFormatString="{0:MMM dd, yyyy hh:mm tt}"
                            NullDisplayText="—" />

                        <asp:BoundField DataField="Feedback"
                            HeaderText="Feedback"
                            HtmlEncode="true"
                            NullDisplayText="—" />
                    </Columns>
                </asp:GridView>
            </div>
        </asp:Panel>
    </div>

    <script type="text/javascript">
        (function () {
            function initAutocomplete(inputId, listId, selectId, postBackOnSelection) {
                var input = document.getElementById(inputId);
                var list = document.getElementById(listId);
                var select = document.getElementById(selectId);

                if (!input || !list || !select) return;

                var matches = [];
                var active = -1;

                function close() {
                    list.style.display = 'none';
                    input.setAttribute('aria-expanded', 'false');
                    active = -1;
                }

                function choose(option) {
                    select.value = option.value;
                    input.value = option.text;
                    close();

                    if (postBackOnSelection) {
                        select.dispatchEvent(
                            new Event('change', { bubbles: true }));
                    }
                }

                function render() {
                    var term = input.value.trim().toLocaleLowerCase();

                    matches = Array.prototype.filter.call(
                        select.options, function (opt) {
                            return opt.value &&
                                (!term ||
                                    opt.text.toLocaleLowerCase().indexOf(term) !== -1 ||
                                    opt.value.indexOf(term) !== -1);
                        }).slice(0, 30);

                    list.innerHTML = '';
                    active = -1;

                    if (!matches.length) {
                        var empty = document.createElement('div');
                        empty.className = 'report-suggestion-empty';
                        empty.textContent = 'No matches found';
                        list.appendChild(empty);
                    }

                    matches.forEach(function (opt) {
                        var btn = document.createElement('button');
                        btn.type = 'button';
                        btn.className = 'report-suggestion';
                        btn.setAttribute('role', 'option');
                        btn.textContent =
                            opt.text + '  (ID: ' + opt.value + ')';

                        btn.addEventListener('mousedown', function (e) {
                            e.preventDefault();
                        });

                        btn.addEventListener('click', function () {
                            choose(opt);
                        });

                        list.appendChild(btn);
                    });

                    list.style.display = 'block';
                    input.setAttribute('aria-expanded', 'true');
                }

                function highlight() {
                    var buttons = list.querySelectorAll('.report-suggestion');

                    for (var i = 0; i < buttons.length; i++) {
                        buttons[i].classList.toggle('active', i === active);
                    }

                    if (active >= 0 && buttons[active]) {
                        buttons[active].scrollIntoView({ block: 'nearest' });
                    }
                }

                input.addEventListener('focus', render);

                input.addEventListener('input', function () {
                    select.selectedIndex = 0;
                    render();
                });

                input.addEventListener('keydown', function (e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        e.stopPropagation();

                        if (list.style.display === 'block' && matches.length) {
                            choose(matches[active >= 0 ? active : 0]);
                        }
                        return;
                    }

                    if (e.key === 'ArrowDown' || e.key === 'ArrowUp') {
                        e.preventDefault();

                        if (list.style.display !== 'block') render();

                        if (matches.length) {
                            active = (
                                active +
                                (e.key === 'ArrowDown' ? 1 : -1) +
                                matches.length
                            ) % matches.length;
                        }

                        highlight();
                    } else if (e.key === 'Escape') {
                        close();
                    }
                });

                input.addEventListener('blur', function () {
                    window.setTimeout(close, 150);
                });

                document.addEventListener('click', function (e) {
                    if (!input.parentNode.contains(e.target)) close();
                });

                if (select.selectedIndex > 0) {
                    input.value = select.options[select.selectedIndex].text;
                }
            }

            function initialize() {
                initAutocomplete(
                    'courseSearch',
                    'courseSuggestions',
            '<%= ddlCourses.ClientID %>',
                true
            );

            initAutocomplete(
                'studentSearch',
                'studentSuggestions',
            '<%= ddlStudents.ClientID %>',
            false
        );
            }

            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', initialize);
            } else {
                initialize();
            }
        })();
    </script>
</asp:Content>
