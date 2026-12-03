
<%@ Page Title="User Account Reports"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="UserAccountReports.aspx.cs"
    Inherits="MiniLMS.UserAccountReports" %>

<asp:Content ID="ReportHead"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>
        .uar-page {
            font-family: 'Segoe UI', Arial, sans-serif;
            color: #243449;
            padding-bottom: 35px;
        }

        .uar-eyebrow {
            color: #7d90a5;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.3px;
        }

        .uar-title {
            font-size: 28px;
            color: #17375e;
            margin: 8px 0;
            font-weight: 700;
        }

        .uar-description {
            color: #718399;
            font-size: 13px;
            line-height: 1.7;
            margin-bottom: 24px;
        }

        .uar-section-title {
            font-size: 18px;
            font-weight: 700;
            color: #17375e;
            margin: 0 0 18px;
        }

        /* SUMMARY CARDS */

        .uar-stats {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 15px;
            margin-bottom: 24px;
        }

        .uar-stat {
            background: #fff;
            border: 1px solid #e1e8f1;
            border-radius: 12px;
            padding: 21px;
            min-height: 105px;
            box-sizing: border-box;
            border-top: 3px solid #2b69a6;
        }

        .uar-stat-label {
            display: block;
            font-size: 12px;
            color: #75869b;
            font-weight: 600;
            margin-bottom: 13px;
        }

        .uar-stat-number {
            display: block;
            font-size: 29px;
            font-weight: 750;
            color: #17375e;
        }

        .uar-stat-green {
            border-top-color: #30956a;
        }

        .uar-stat-orange {
            border-top-color: #d49b42;
        }

        .uar-stat-gray {
            border-top-color: #8996a8;
        }

        /* PANELS */

        .uar-panel {
            background: #fff;
            border: 1px solid #e1e8f1;
            border-radius: 13px;
            padding: 25px;
            margin-bottom: 22px;
        }

        /* FILTERS */

        .uar-filters {
            display: grid;
            grid-template-columns:
                minmax(180px, 2fr)
                repeat(4, minmax(120px, 1fr));
            gap: 13px;
            align-items: end;
        }

        .uar-field label {
            display: block;
            color: #52647a;
            font-size: 12px;
            font-weight: 650;
            margin-bottom: 7px;
        }

        .uar-input {
            display: block;
            width: 100%;
            box-sizing: border-box;
            border: 1px solid #dce4ed;
            background: #fbfcfe;
            border-radius: 8px;
            padding: 11px 12px;
            color: #26394e;
            font-size: 13px;
            min-height: 43px;
        }

        .uar-input:focus {
            outline: none;
            border-color: #2b69a6;
            box-shadow: 0 0 0 3px rgba(43, 105, 166, .1);
        }

        .uar-actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-top: 18px;
        }

        .uar-btn {
            border: none;
            background: #2563a6;
            color: white;
            padding: 11px 20px;
            border-radius: 8px;
            font-weight: 650;
            cursor: pointer;
            font-size: 13px;
        }

        .uar-btn:hover {
            background: #194f87;
        }

        .uar-btn-secondary {
            background: #edf2f7;
            color: #42566c;
        }

        .uar-btn-secondary:hover {
            background: #e0e8f0;
        }

        .uar-btn-export {
            background: #24744f;
        }

        .uar-btn-export:hover {
            background: #195c3d;
        }

        /* USER TABLE */

        .uar-table-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 15px;
        }

        .uar-result-count {
            color: #718399;
            font-size: 12px;
        }

        .uar-table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        .uar-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 12px;
        }

        .uar-table th {
            background: #f5f8fc;
            color: #52647a;
            padding: 13px 11px;
            border-bottom: 1px solid #dfe7f0;
            text-align: left;
            font-weight: 700;
            white-space: nowrap;
        }

        .uar-table td {
            padding: 13px 11px;
            border-bottom: 1px solid #edf1f6;
            color: #34475d;
            vertical-align: middle;
        }

        .uar-table tr:hover td {
            background: #fafcff;
        }

        .uar-name {
            font-weight: 650;
            color: #203b5a;
        }

        .uar-email {
            color: #718399;
            font-size: 11px;
            margin-top: 3px;
            overflow-wrap: anywhere;
        }

        .uar-badge {
            display: inline-block;
            padding: 5px 9px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 650;
            white-space: nowrap;
        }

        .uar-active,
        .uar-approved {
            color: #23734e;
            background: #e5f5eb;
        }

        .uar-inactive {
            color: #697789;
            background: #edf0f4;
        }

        .uar-pending {
            color: #9a671a;
            background: #fff3db;
        }

        .uar-message {
            display: block;
            color: #a63c3c;
            font-size: 13px;
            font-weight: 600;
            margin-top: 14px;
        }

        .uar-footnote {
            color: #8190a2;
            font-size: 12px;
            line-height: 1.7;
            margin-top: 16px;
        }

        @media (max-width: 1100px) {
            .uar-stats {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .uar-filters {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 600px) {
            .uar-stats,
            .uar-filters {
                grid-template-columns: 1fr;
            }

            .uar-panel {
                padding: 18px;
            }

            .uar-title {
                font-size: 24px;
            }

            .uar-table-header {
                align-items: flex-start;
                flex-direction: column;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="ReportBody"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="uar-page">

        <!-- PAGE HEADING -->

        <span class="uar-eyebrow">
            ADMINISTRATION / REPORTS
        </span>

        <h1 class="uar-title">
            User Account Report
        </h1>

        <p class="uar-description">
            View registered user accounts, account status,
            approval status, and user distribution.
            This report is available to administrators only.
        </p>

        <!-- ACCOUNT SUMMARY -->

        <h2 class="uar-section-title">
            Account Overview
        </h2>

        <div class="uar-stats">

            <div class="uar-stat">
                <span class="uar-stat-label">Total Users</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litTotalUsers" runat="server" />
                </strong>
            </div>

            <div class="uar-stat">
                <span class="uar-stat-label">Students</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litTotalStudents" runat="server" />
                </strong>
            </div>

            <div class="uar-stat">
                <span class="uar-stat-label">Instructors</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litTotalInstructors" runat="server" />
                </strong>
            </div>

            <div class="uar-stat">
                <span class="uar-stat-label">Administrators</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litTotalAdmins" runat="server" />
                </strong>
            </div>

            <div class="uar-stat uar-stat-green">
                <span class="uar-stat-label">Active Accounts</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litActiveUsers" runat="server" />
                </strong>
            </div>

            <div class="uar-stat uar-stat-gray">
                <span class="uar-stat-label">Inactive Accounts</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litInactiveUsers" runat="server" />
                </strong>
            </div>

            <div class="uar-stat uar-stat-orange">
                <span class="uar-stat-label">Pending Approvals</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litPendingApprovals" runat="server" />
                </strong>
            </div>

            <div class="uar-stat uar-stat-green">
                <span class="uar-stat-label">Approved Accounts</span>
                <strong class="uar-stat-number">
                    <asp:Literal ID="litApprovedUsers" runat="server" />
                </strong>
            </div>

        </div>

        <!-- SEARCH AND FILTERS -->

        <div class="uar-panel">

            <h2 class="uar-section-title">
                Search and Filter Accounts
            </h2>

            <div class="uar-filters">

                <div class="uar-field">
                    <label>Search Users</label>

                    <asp:TextBox
                        ID="txtSearch"
                        runat="server"
                        CssClass="uar-input"
                        MaxLength="150"
                        placeholder="Name, email, or user ID..." />
                </div>

                <div class="uar-field">
                    <label>Role</label>

                    <asp:DropDownList
                        ID="ddlRole"
                        runat="server"
                        CssClass="uar-input">

                        <asp:ListItem Text="All Roles" Value="" />
                        <asp:ListItem Text="Student" Value="Student" />
                        <asp:ListItem Text="Instructor" Value="Instructor" />
                        <asp:ListItem Text="Admin" Value="Admin" />

                    </asp:DropDownList>
                </div>

                <div class="uar-field">
                    <label>Account Status</label>

                    <asp:DropDownList
                        ID="ddlStatus"
                        runat="server"
                        CssClass="uar-input">

                        <asp:ListItem Text="All Statuses" Value="" />
                        <asp:ListItem Text="Active" Value="1" />
                        <asp:ListItem Text="Inactive" Value="0" />

                    </asp:DropDownList>
                </div>

                <div class="uar-field">
                    <label>Approval Status</label>

                    <asp:DropDownList
                        ID="ddlApproval"
                        runat="server"
                        CssClass="uar-input">

                        <asp:ListItem Text="All Approvals" Value="" />
                        <asp:ListItem Text="Approved" Value="1" />
                        <asp:ListItem Text="Pending" Value="0" />

                    </asp:DropDownList>
                </div>

                <div class="uar-field">
                    <label>Program</label>

                    <asp:DropDownList
                        ID="ddlProgram"
                        runat="server"
                        CssClass="uar-input" />
                </div>

            </div>

            <!-- ACTION BUTTONS -->

            <div class="uar-actions">

                <asp:Button
                    ID="btnSearch"
                    runat="server"
                    Text="Apply Filters"
                    CssClass="uar-btn"
                    OnClick="btnSearch_Click" />

                <asp:Button
                    ID="btnReset"
                    runat="server"
                    Text="Reset Filters"
                    CssClass="uar-btn uar-btn-secondary"
                    OnClick="btnReset_Click" />

                <asp:Button
                    ID="btnExportPDF"
                    runat="server"
                    Text="Download PDF"
                    CssClass="uar-btn uar-btn-export"
                    OnClick="btnExportPDF_Click" />

            </div>

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="uar-message" />

        </div>

        <!-- USER ACCOUNT TABLE -->

        <div class="uar-panel">

            <div class="uar-table-header">

                <h2 class="uar-section-title"
                    style="margin-bottom:0;">
                    User Account Details
                </h2>

                <span class="uar-result-count">
                    Showing
                    <asp:Literal
                        ID="litResultCount"
                        runat="server"
                        Text="0" />
                    matching accounts
                </span>

            </div>

            <div class="uar-table-wrap">

                <asp:GridView
                    ID="gvUsers"
                    runat="server"
                    AutoGenerateColumns="false"
                    CssClass="uar-table"
                    GridLines="None"
                    EmptyDataText="No user accounts match the selected filters.">

                    <Columns>

                        <asp:BoundField
                            DataField="UserID"
                            HeaderText="User ID" />

                        <asp:TemplateField HeaderText="User">
                            <ItemTemplate>

                                <div class="uar-name">
                                    <%#: Eval("FullName") %>
                                </div>

                                <div class="uar-email">
                                    <%#: Eval("Email") %>
                                </div>

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField
                            DataField="Role"
                            HeaderText="Role"
                            HtmlEncode="true" />

                        <asp:TemplateField HeaderText="Program">
                            <ItemTemplate>
                                <%# Eval("ProgramCode") == DBNull.Value
                                    ? "—"
                                    : Server.HtmlEncode(
                                        Convert.ToString(
                                            Eval("ProgramCode"))) %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Year Level">
                            <ItemTemplate>
                                <%# Eval("YearLevel") == DBNull.Value
                                    ? "—"
                                    : Server.HtmlEncode(
                                        Convert.ToString(
                                            Eval("YearLevel"))) %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Account Status">
                            <ItemTemplate>

                                <span class='<%# Convert.ToBoolean(Eval("IsActive"))
                                    ? "uar-badge uar-active"
                                    : "uar-badge uar-inactive" %>'>

                                    <%# Convert.ToBoolean(Eval("IsActive"))
                                        ? "Active"
                                        : "Inactive" %>

                                </span>

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Approval">
                            <ItemTemplate>

                                <span class='<%# Convert.ToBoolean(Eval("IsApproved"))
                                    ? "uar-badge uar-approved"
                                    : "uar-badge uar-pending" %>'>

                                    <%# Convert.ToBoolean(Eval("IsApproved"))
                                        ? "Approved"
                                        : "Pending" %>

                                </span>

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField
                            DataField="CreatedAt"
                            HeaderText="Registered"
                            DataFormatString="{0:MMM dd, yyyy}" />

                    </Columns>

                </asp:GridView>

            </div>

            <p class="uar-footnote">
                Account totals show all registered users.
                The table displays accounts matching the
                selected filters. This report is read-only.
            </p>

        </div>

    </div>

</asp:Content>
