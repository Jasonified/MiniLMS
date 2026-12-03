<%@ Page Title="Course Manager"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Courses.aspx.cs"
    Inherits="MiniLMS.InstructorCourses" %>

<asp:Content ID="CoursesHead"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>
        /* =====================================
       GENERAL LAYOUT
       ===================================== */

        .courses-workspace {
            width: 100%;
            color: #243449;
            font-family: "Segoe UI", Arial, sans-serif;
        }

            .courses-workspace *,
            .courses-workspace *::before,
            .courses-workspace *::after {
                box-sizing: border-box;
            }

        .page-header {
            margin-bottom: 27px;
        }

            .page-header::before {
                content: "INSTRUCTOR PORTAL";
                display: block;
                color: #8a9ab0;
                font-size: 11px;
                font-weight: 700;
                letter-spacing: 1.2px;
                margin-bottom: 8px;
            }

            .page-header h1 {
                font-size: 27px;
                font-weight: 720;
                color: #1e3047;
                margin: 0 0 8px;
            }

            .page-header p {
                color: #72849a;
                font-size: 13px;
                line-height: 1.7;
                margin: 0;
            }

        .card {
            background: #fff;
            border: 1px solid #e3eaf2;
            border-radius: 13px;
            padding: 27px 30px;
            margin-bottom: 20px;
            box-shadow: none;
        }

        .card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 20px;
        }

            .card-header h2 {
                font-size: 20px;
                color: #17375e;
                margin: 0;
            }

            .card-header p {
                color: #7b8a9b;
                font-size: 13px;
                margin: 6px 0 0;
            }

        .message {
            display: block;
            margin: 12px 0 16px;
            font-size: 13px;
            font-weight: 600;
        }

            .message:empty {
                display: none;
            }

        /* =====================================
       BUTTONS
       ===================================== */

        .courses-workspace .btn {
            display: inline-block;
            padding: 10px 16px;
            border: 1px solid transparent;
            border-radius: 8px;
            background: #2563a6;
            color: #fff;
            font-family: "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            font-weight: 650;
            text-decoration: none;
            cursor: pointer;
            transition: background .2s, border-color .2s, transform .2s;
        }

            .courses-workspace .btn:hover {
                background: #195692;
            }

            .courses-workspace .btn:focus-visible {
                outline: 3px solid #93c5fd;
                outline-offset: 2px;
            }

        .courses-workspace .btn-secondary {
            background: #edf3fa;
            color: #2b5985;
        }

            .courses-workspace .btn-secondary:hover {
                background: #dbeafb;
            }

        .courses-workspace .btn-danger {
            background: #fff0f0;
            color: #ad4242;
        }

            .courses-workspace .btn-danger:hover {
                background: #ffe4e4;
            }

        .courses-workspace .btn-small {
            padding: 8px 12px;
            font-size: 12px;
            margin: 2px;
        }

        .actions {
            display: flex;
            gap: 9px;
            flex-wrap: wrap;
        }

        /* =====================================
       FORM ELEMENTS
       ===================================== */

        .form-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 16px;
            margin-bottom: 17px;
        }

        .lesson-form {
            grid-template-columns: 2fr 1fr 1fr;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

            .field.full {
                grid-column: 1 / -1;
            }

            .field label {
                font-size: 13px;
                font-weight: 600;
                color: #4b5d70;
            }

        .form-control {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #dce4ed;
            border-radius: 8px;
            background: #fff;
            color: #243449;
            font: 14px "Segoe UI", Arial, sans-serif;
            outline: none;
        }

            .form-control:focus {
                border-color: #2563a6;
                box-shadow: 0 0 0 3px rgba(35, 105, 181, .10);
            }

        textarea.form-control {
            min-height: 110px;
            resize: vertical;
        }

        /* =====================================
       DESIGN C - COMPACT COURSE LIST
       ===================================== */

        .course-list-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            margin-bottom: 18px;
        }

            .course-list-header h2 {
                margin: 0 0 6px;
                color: #17375e;
                font-size: 20px;
            }

            .course-list-header p {
                margin: 0;
                color: #72849a;
                font-size: 13px;
            }

        .course-list-label {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 8px 12px;
            background: #f1f6fc;
            border: 1px solid #e0eaf5;
            border-radius: 8px;
            color: #4776a9;
            font-size: 12px;
            font-weight: 650;
            white-space: nowrap;
        }

            .course-list-label::before {
                content: "";
                width: 7px;
                height: 7px;
                background: #2563a6;
                border-radius: 50%;
            }

        .course-search-wrapper {
            position: relative;
            margin-bottom: 20px;
        }

            .course-search-wrapper .form-control {
                padding: 12px 15px 12px 43px;
                background: #fbfcfe;
                border-radius: 10px;
            }

        .course-search-icon {
            position: absolute;
            top: 50%;
            left: 15px;
            transform: translateY(-50%);
            width: 17px;
            height: 17px;
            color: #8091a5;
            pointer-events: none;
        }

        .course-search-empty {
            display: none;
            margin: 12px 0;
            padding: 15px;
            background: #f8fafc;
            border-radius: 9px;
            color: #72849a;
            font-size: 13px;
            text-align: center;
        }

        /*
       The original GridView is retained.
       CSS transforms each data row into a card.
       This preserves ASP.NET RowCommand behavior.
    */

        .course-list-scroll {
            width: 100%;
        }

        .course-list-grid {
            display: block;
            width: 100%;
            border: 0;
            border-collapse: separate;
            font-size: 13px;
        }

            .course-list-grid tbody {
                display: flex;
                flex-direction: column;
                gap: 12px;
                width: 100%;
            }

            .course-list-grid tr {
                display: grid;
                grid-template-columns: 56px minmax(0, 1fr) auto;
                grid-template-areas:
                    "icon title status"
                    "icon description status"
                    "actions actions actions";
                column-gap: 14px;
                row-gap: 5px;
                align-items: center;
                width: 100%;
                padding: 18px 20px;
                background: #fff;
                border: 1px solid #e4eaf2;
                border-radius: 12px;
                transition: border-color .2s, box-shadow .2s;
            }

                .course-list-grid tr:hover {
                    border-color: #c9d9ea;
                    box-shadow: 0 4px 15px rgba(27, 51, 80, .05);
                }

                /* Hide the GridView's original column headings. */
                .course-list-grid tr:has(th) {
                    display: none;
                }

            .course-list-grid td {
                border: 0;
                padding: 0;
                min-width: 0;
            }

                /* Course ID becomes a book icon tile. */
                .course-list-grid td:nth-child(1) {
                    grid-area: icon;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 48px;
                    height: 48px;
                    overflow: hidden;
                    border-radius: 11px;
                    background: #eaf2fb;
                    color: transparent;
                    font-size: 0;
                    position: relative;
                }

                    .course-list-grid td:nth-child(1)::after {
                        content: "";
                        width: 23px;
                        height: 23px;
                        background-repeat: no-repeat;
                        background-position: center;
                        background-size: contain;
                        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='%232563a6' stroke-width='1.8' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M4 19.5A2.5 2.5 0 0 1 6.5 17H20'/%3E%3Cpath d='M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z'/%3E%3C/svg%3E");
                    }

                /* Course title */
                .course-list-grid td:nth-child(2) {
                    grid-area: title;
                    align-self: end;
                    color: #17375e;
                    font-size: 15px;
                    font-weight: 700;
                    overflow-wrap: anywhere;
                }

                /* Course description */
                .course-list-grid td:nth-child(3) {
                    grid-area: description;
                    align-self: start;
                    color: #7b8a9b;
                    font-size: 12px;
                    line-height: 1.6;
                    overflow-wrap: anywhere;
                }

                /* Publishing status */
                .course-list-grid td:nth-child(4) {
                    grid-area: status;
                    align-self: start;
                    justify-self: end;
                }

        .course-status {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            white-space: nowrap;
        }

            .course-status::before {
                content: "";
                width: 7px;
                height: 7px;
                border-radius: 50%;
                background: currentColor;
            }

            .course-status.published {
                background: #e8f7ef;
                color: #218451;
            }

            .course-status.unpublished {
                background: #f1f4f8;
                color: #6d7d90;
            }

        /* Course actions */
        .course-list-grid td:nth-child(5) {
            grid-area: actions;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 9px;
            padding-top: 13px;
            margin-top: 10px;
            border-top: 1px solid #edf1f6;
        }

        .course-list-grid .course-manage-btn {
            background: #2563a6;
            color: white;
            padding: 10px 17px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 650;
            margin: 0;
        }

            .course-list-grid .course-manage-btn:hover {
                background: #195692;
            }

        .course-list-grid .course-publish-btn {
            background: #f1f6fc;
            color: #2b5985;
            border: 1px solid #e0eaf5;
            padding: 10px 15px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 650;
            margin: 0;
        }

            .course-list-grid .course-publish-btn:hover {
                background: #e5effa;
            }

        /*
       GridView empty-data row:
       keep it visible without the card layout.
    */

        .course-list-grid tr:has(td:only-child) {
            display: block;
            padding: 25px;
            text-align: center;
        }

            .course-list-grid tr:has(td:only-child) td {
                display: block;
                width: auto;
                height: auto;
                background: transparent;
                color: #72849a;
                font-size: 13px;
            }

                .course-list-grid tr:has(td:only-child) td::after {
                    display: none;
                }

        /* =====================================
       SELECTED COURSE WORKSPACE
       ===================================== */

        .course-workspace-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            padding: 26px 30px;
            margin-bottom: 22px;
            background: #fff;
            border: 1px solid #e1e9f2;
            border-radius: 13px;
        }

        .workspace-eyebrow {
            display: block;
            margin-bottom: 9px;
            color: #2369b5;
            font-size: 11px;
            font-weight: 750;
            letter-spacing: 1px;
        }

        .course-workspace-header h2 {
            margin: 0 0 8px;
            color: #17375e;
            font-size: 23px;
            font-weight: 750;
        }

        .course-workspace-header p {
            margin: 0;
            color: #72849a;
            font-size: 13px;
            line-height: 1.6;
        }

        .course-workspace-header .btn {
            flex-shrink: 0;
            white-space: nowrap;
        }

        .selected-name {
            display: inline-block;
            background: #f1f6fc;
            color: #356da9;
            padding: 7px 12px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
        }

        /* =====================================
       MODULES / LESSONS TABLES
       ===================================== */

        .table-scroll {
            width: 100%;
            overflow-x: auto;
        }

        .data-grid {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
        }

            .data-grid th {
                background: #f8fafc;
                color: #52647a;
                text-align: left;
                font-weight: 700;
                padding: 14px;
                white-space: nowrap;
                border-bottom: 1px solid #e3eaf2;
            }

            .data-grid td {
                padding: 15px 14px;
                border-bottom: 1px solid #edf1f6;
                vertical-align: middle;
            }

            .data-grid tr:hover td {
                background: #fafcff;
            }

        /* =====================================
       LESSON DETAILS / MATERIALS
       ===================================== */

        .details-panel {
            background: #f8fbff;
            border: 1px solid #e0eaf4;
            border-radius: 12px;
            padding: 20px;
            margin-top: 20px;
        }

            .details-panel h3 {
                margin: 0 0 10px;
                font-size: 17px;
                color: #17375e;
            }

        .details-meta {
            color: #7c8b9c;
            font-size: 13px;
        }

        .details-description {
            white-space: pre-wrap;
            overflow-wrap: anywhere;
            line-height: 1.7;
            margin-top: 15px;
            font-size: 14px;
        }

        .upload-area {
            border: 2px dashed #cbdced;
            background: #fff;
            padding: 22px;
            border-radius: 12px;
            margin: 15px 0;
        }

            .upload-area input[type=file] {
                display: block;
                max-width: 100%;
                margin: 12px 0;
            }

        .upload-help {
            font-size: 12px;
            color: #718096;
            line-height: 1.6;
        }

        /* =====================================
       RESPONSIVE DESIGN
       ===================================== */

        @media (max-width: 850px) {
            .form-grid,
            .lesson-form {
                grid-template-columns: 1fr;
            }

            .card {
                padding: 20px;
            }

            .card-header {
                flex-direction: column;
                align-items: flex-start;
            }
        }

        @media (max-width: 600px) {
            .course-workspace-header {
                flex-direction: column;
                align-items: flex-start;
                padding: 22px;
            }

                .course-workspace-header .btn {
                    width: 100%;
                }

            .course-list-header {
                align-items: flex-start;
                flex-direction: column;
            }

            .course-list-grid tr {
                grid-template-columns: 46px minmax(0, 1fr);
                grid-template-areas:
                    "icon title"
                    "icon description"
                    "status status"
                    "actions actions";
                padding: 15px;
                column-gap: 12px;
            }

            .course-list-grid td:nth-child(1) {
                width: 44px;
                height: 44px;
            }

            .course-list-grid td:nth-child(4) {
                justify-self: start;
                margin-top: 9px;
            }

            .course-list-grid td:nth-child(5) {
                justify-content: stretch;
                flex-wrap: wrap;
            }

                .course-list-grid td:nth-child(5) .btn {
                    flex: 1 1 120px;
                    text-align: center;
                }
        }

        @media (max-width: 400px) {
            .card {
                padding: 15px;
            }

            .course-list-grid td:nth-child(2) {
                font-size: 14px;
            }

            .course-list-grid td:nth-child(5) {
                flex-direction: column;
                align-items: stretch;
            }

                .course-list-grid td:nth-child(5) .btn {
                    width: 100%;
                    flex: auto;
                }
        }

        /* DESIGN 2: MODULE AND LESSON CARDS */
        .module-entry-form, .lesson-entry-form {
            background: #f4f8fd;
            border-radius: 12px;
            padding: 22px;
            margin-bottom: 24px
        }

            .module-entry-form .form-grid {
                grid-template-columns: minmax(0,2.5fr) minmax(130px,.8fr) auto;
                align-items: end;
                margin-bottom: 0
            }

            .module-entry-form .actions {
                align-self: end;
                align-items: center
            }

                .module-entry-form .actions .btn {
                    min-height: 43px;
                    white-space: nowrap
                }

            .lesson-entry-form .actions {
                margin-top: 16px
            }

        .module-cards, .lesson-cards {
            overflow: visible;
            margin-top: 0 !important
        }

            .module-cards .data-grid, .lesson-cards .data-grid {
                display: block;
                width: 100%;
                border: 0;
                border-collapse: separate
            }

                .module-cards .data-grid tbody, .lesson-cards .data-grid tbody {
                    display: flex;
                    flex-direction: column;
                    gap: 14px
                }

                .module-cards .data-grid tr, .lesson-cards .data-grid tr {
                    display: grid;
                    grid-template-columns: 72px minmax(0,1fr) auto;
                    grid-template-areas: 'icon title actions' 'icon meta actions';
                    align-items: center;
                    column-gap: 18px;
                    row-gap: 6px;
                    border: 1px solid #dce7f5;
                    border-radius: 14px;
                    padding: 22px 24px;
                    background: #fff;
                    min-height: 132px
                }

                    .module-cards .data-grid tr:has(th), .lesson-cards .data-grid tr:has(th) {
                        display: none
                    }

                .module-cards .data-grid td, .lesson-cards .data-grid td {
                    padding: 0 !important;
                    border: 0 !important;
                    background: transparent !important;
                    min-width: 0
                }

                    .module-cards .data-grid td:first-child, .lesson-cards .data-grid td:first-child {
                        grid-area: title;
                        color: #17375e;
                        font-size: 17px;
                        font-weight: 700;
                        overflow-wrap: anywhere
                    }

                    .module-cards .data-grid td:nth-child(2), .lesson-cards .data-grid td:nth-child(2) {
                        grid-area: meta;
                        color: #6c83a1;
                        font-size: 13px
                    }

                        .module-cards .data-grid td:nth-child(2)::before, .lesson-cards .data-grid td:nth-child(2)::before {
                            content: 'Order: ';
                            font-weight: 500
                        }

                    .module-cards .data-grid td:last-child, .lesson-cards .data-grid td:last-child {
                        grid-area: actions;
                        display: flex;
                        gap: 9px;
                        align-items: center;
                        justify-content: flex-end;
                        flex-wrap: wrap
                    }

                    .module-cards .data-grid td:first-child::before, .lesson-cards .data-grid td:first-child::before {
                        content: '▤';
                        position: absolute;
                        left: 24px;
                        top: 50%;
                        transform: translateY(-50%);
                        width: 60px;
                        height: 60px;
                        border-radius: 14px;
                        background: #e4efff;
                        color: #1e65c0;
                        font-size: 34px;
                        font-weight: 400;
                        display: flex;
                        align-items: center;
                        justify-content: center
                    }

                .module-cards .data-grid tr, .lesson-cards .data-grid tr {
                    position: relative
                }

                .lesson-cards .data-grid tr {
                    grid-template-areas: 'icon title actions' 'icon meta actions' 'icon duration actions';
                    min-height: 142px
                }

                .lesson-cards .data-grid td:nth-child(3) {
                    grid-area: duration;
                    color: #6c83a1;
                    font-size: 13px
                }

                    .lesson-cards .data-grid td:nth-child(3)::after {
                        content: ' min'
                    }

                .module-cards .data-grid .btn, .lesson-cards .data-grid .btn {
                    margin: 0;
                    padding: 10px 15px;
                    white-space: nowrap
                }

                .module-cards .data-grid tr:has(td:only-child), .lesson-cards .data-grid tr:has(td:only-child) {
                    display: block;
                    min-height: 0;
                    text-align: center;
                    color: #718096
                }

                    .module-cards .data-grid tr:has(td:only-child) td::before, .lesson-cards .data-grid tr:has(td:only-child) td::before {
                        display: none
                    }

        @media(max-width:900px) {
            .module-entry-form .form-grid {
                grid-template-columns: minmax(0,1fr) 160px
            }

            .module-entry-form .actions {
                grid-column: 1/-1
            }

            .module-cards .data-grid tr, .lesson-cards .data-grid tr {
                grid-template-columns: 62px minmax(0,1fr);
                grid-template-areas: 'icon title' 'icon meta' 'actions actions';
                padding: 18px
            }

            .lesson-cards .data-grid tr {
                grid-template-areas: 'icon title' 'icon meta' 'icon duration' 'actions actions'
            }

            .module-cards .data-grid td:last-child, .lesson-cards .data-grid td:last-child {
                border-top: 1px solid #edf1f6 !important;
                padding-top: 14px !important;
                margin-top: 10px;
                justify-content: flex-start
            }

            .module-cards .data-grid td:first-child::before, .lesson-cards .data-grid td:first-child::before {
                left: 18px;
                top: 18px;
                transform: none;
                width: 50px;
                height: 50px
            }
        }

        @media(max-width:600px) {
            .module-entry-form .form-grid {
                grid-template-columns: 1fr
            }

            .module-entry-form, .lesson-entry-form {
                padding: 15px
            }

            .module-cards .data-grid td:last-child, .lesson-cards .data-grid td:last-child {
                flex-wrap: wrap
            }

            .module-cards .data-grid .btn, .lesson-cards .data-grid .btn {
                flex: 1 1 auto;
                text-align: center
            }
        }


        /* PHASE 2: MODULE ASSIGNMENTS */
        .assignment-entry {
            background: #f4f8fd;
            border: 1px solid #e2ecf7;
            border-radius: 12px;
            padding: 22px;
            margin-bottom: 22px
        }

        .assignment-fields {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 15px
        }

            .assignment-fields .full {
                grid-column: 1/-1
            }

        .assignment-list .data-grid {
            display: block;
            border: 0
        }

            .assignment-list .data-grid tbody {
                display: flex;
                flex-direction: column;
                gap: 12px
            }

            .assignment-list .data-grid tr {
                display: grid;
                grid-template-columns: minmax(0,2fr) minmax(120px,1fr) minmax(90px,.5fr) auto;
                align-items: center;
                gap: 14px;
                border: 1px solid #dce7f5;
                border-radius: 12px;
                padding: 18px;
                background: #fff
            }

                .assignment-list .data-grid tr:has(th) {
                    display: none
                }

            .assignment-list .data-grid td {
                padding: 0;
                border: 0;
                overflow-wrap: anywhere
            }

                .assignment-list .data-grid td:first-child {
                    font-weight: 700;
                    color: #17375e
                }

                .assignment-list .data-grid td:last-child {
                    display: flex;
                    gap: 6px;
                    flex-wrap: wrap;
                    justify-content: flex-end
                }

            .assignment-list .data-grid tr:has(td:only-child) {
                display: block;
                text-align: center
            }

                .assignment-list .data-grid tr:has(td:only-child) td {
                    font-weight: 400
                }

        @media(max-width:850px) {
            .assignment-fields {
                grid-template-columns: 1fr
            }

            .assignment-list .data-grid tr {
                grid-template-columns: 1fr 1fr
            }

            .assignment-list .data-grid td:last-child {
                grid-column: 1/-1;
                justify-content: flex-start
            }
        }

        @media(max-width:520px) {
            .assignment-list .data-grid tr {
                grid-template-columns: 1fr
            }

            .assignment-list .data-grid td:last-child {
                grid-column: auto
            }
        }


        /* OPTION A: focused, accessible course workspace tabs */
        .course-tabbar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin: 0 0 18px;
            padding: 8px;
            background: #f0f5fb;
            border: 1px solid #e0e9f3;
            border-radius: 12px
        }

        .course-tab {
            appearance: none;
            border: 1px solid transparent;
            background: transparent;
            color: #4b6480;
            border-radius: 9px;
            padding: 12px 18px;
            font: 650 13px "Segoe UI",Arial,sans-serif;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 9px
        }

            .course-tab:hover {
                background: #e2edf9;
                color: #17375e
            }

            .course-tab[aria-selected="true"] {
                background: #2563a6;
                color: white;
                box-shadow: 0 2px 6px rgba(25,74,132,.14)
            }

            .course-tab:focus-visible {
                outline: 3px solid #93c5fd;
                outline-offset: 2px
            }

        .course-tab-content {
            min-height: 110px
        }

        .course-tab-help {
            display: none;
            background: white;
            border: 1px dashed #c4d5e8;
            border-radius: 12px;
            padding: 28px;
            margin-bottom: 18px;
            color: #647b96;
            font-size: 13px;
            line-height: 1.7
        }

            .course-tab-help strong {
                display: block;
                color: #17375e;
                font-size: 16px;
                margin-bottom: 6px
            }

            .course-tab-help .btn {
                margin-top: 12px
            }

            .course-tabbar[hidden], .course-tab-help[hidden] {
                display: none !important
            }

        @media(max-width:600px) {
            .course-tabbar {
                display: grid;
                grid-template-columns: 1fr 1fr
            }

            .course-tab {
                justify-content: center;
                padding: 11px 7px;
                font-size: 12px
            }
        }


        /* ==========================================================
   COURSE MANAGER REIMAGINED — full-page instructor experience
   Presentation only. ASP.NET controls and server events remain.
   ========================================================== */
        .courses-workspace {
            --ink: #142b46;
            --muted: #73849a;
            --line: #e5edf5;
            --blue: #1766d1;
            --canvas: #f4f7fc;
            color: var(--ink);
            max-width: 1550px;
            margin: 0 auto
        }

            .courses-workspace .page-header {
                background: linear-gradient(115deg,#102e50 0%,#174d82 67%,#2469aa 100%);
                border-radius: 20px;
                padding: 34px 38px;
                margin-bottom: 24px;
                color: #fff;
                position: relative;
                overflow: hidden
            }

                .courses-workspace .page-header::before {
                    content: 'INSTRUCTOR WORKSPACE';
                    color: #a6c8f4;
                    margin-bottom: 12px
                }

                .courses-workspace .page-header::after {
                    content: '';
                    position: absolute;
                    width: 300px;
                    height: 300px;
                    border: 1px solid rgba(255,255,255,.13);
                    border-radius: 50%;
                    right: -85px;
                    top: -150px;
                    pointer-events: none
                }

                .courses-workspace .page-header h1 {
                    color: #fff;
                    font-size: 30px;
                    letter-spacing: -.7px
                }

                .courses-workspace .page-header p {
                    color: #d1e2f5;
                    max-width: 680px;
                    font-size: 14px
                }

            .courses-workspace .card {
                border: 1px solid var(--line);
                border-radius: 18px;
                box-shadow: 0 8px 28px rgba(20,50,83,.045);
                padding: 25px
            }

            .courses-workspace .btn {
                border-radius: 10px;
                min-height: 39px
            }

                .courses-workspace .btn:not(.btn-secondary):not(.btn-danger):not(.course-publish-btn) {
                    background: var(--blue)
                }

                .courses-workspace .btn:not(.btn-secondary):not(.btn-danger):hover {
                    filter: brightness(.93)
                }
            /* Course chooser becomes a clean, dedicated gallery */
            .courses-workspace #instructorCoursesSearch {
                background: #fff
            }

            .courses-workspace .course-list-header h2 {
                font-size: 24px
            }

            .courses-workspace .course-list-grid tbody {
                display: grid;
                grid-template-columns: repeat(2,minmax(0,1fr));
                gap: 16px
            }

            .courses-workspace .course-list-grid tr {
                grid-template-columns: 52px minmax(0,1fr);
                grid-template-areas: 'icon title' 'description description' 'status status' 'actions actions';
                align-content: start;
                min-height: 230px;
                padding: 23px;
                border-radius: 16px;
                gap: 10px
            }

            .courses-workspace .course-list-grid td:nth-child(4) {
                justify-self: start;
                align-self: center
            }

            .courses-workspace .course-list-grid td:nth-child(5) {
                justify-content: space-between;
                margin-top: auto
            }

            .courses-workspace .course-list-grid td:nth-child(2) {
                font-size: 17px
            }

            .courses-workspace .course-list-grid td:nth-child(3) {
                display: -webkit-box;
                -webkit-line-clamp: 3;
                -webkit-box-orient: vertical;
                overflow: hidden
            }
            /* Workspace header is distinct from the course picker */
            .courses-workspace .course-workspace-header {
                border-radius: 17px;
                background: #fff;
                padding: 22px 26px;
                margin-bottom: 18px
            }

                .courses-workspace .course-workspace-header h2 {
                    font-size: 24px
                }
        /* New two-column application shell */
        .cm-shell {
            display: grid;
            grid-template-columns: 255px minmax(0,1fr);
            gap: 20px;
            align-items: start
        }

        .cm-sidebar {
            position: sticky;
            top: 90px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 18px;
            padding: 18px 12px;
            box-shadow: 0 8px 28px rgba(20,50,83,.04)
        }

        .cm-sidebar-title {
            padding: 7px 13px 15px;
            font-size: 11px;
            letter-spacing: 1.3px;
            font-weight: 800;
            color: #8294aa
        }

        .cm-step {
            width: 100%;
            display: flex;
            align-items: center;
            gap: 12px;
            text-align: left;
            background: transparent;
            border: 0;
            border-radius: 11px;
            padding: 13px 12px;
            margin: 3px 0;
            cursor: pointer;
            font: 600 13px 'Segoe UI',Arial,sans-serif;
            color: #52677f
        }

            .cm-step:hover {
                background: #f1f6fd;
                color: #174d82
            }

            .cm-step[aria-current='step'] {
                background: #eaf2ff;
                color: #115cbb;
                box-shadow: inset 3px 0 #1766d1
            }

        .cm-step-number {
            width: 30px;
            height: 30px;
            flex: none;
            display: grid;
            place-items: center;
            border-radius: 9px;
            background: #edf2f8;
            color: #57728f;
            font-size: 12px;
            font-weight: 800
        }

        .cm-step[aria-current='step'] .cm-step-number {
            background: #1766d1;
            color: #fff
        }

        .cm-nav-group {
            margin: 4px 0
        }

        .cm-parent .cm-nav-chevron {
            margin-left: auto;
            color: #8da1b6;
            font-size: 15px;
            transition: transform .18s
        }

        .cm-parent.cm-parent-open .cm-nav-chevron {
            transform: rotate(180deg)
        }

        .cm-submenu {
            display: none;
            margin: 2px 0 9px 27px;
            padding-left: 14px;
            border-left: 2px solid #e2eaf4
        }

            .cm-submenu.cm-submenu-open {
                display: block
            }

        .cm-substep {
            width: 100%;
            text-align: left;
            background: transparent;
            border: 0;
            border-radius: 9px;
            padding: 11px 12px;
            margin: 2px 0;
            cursor: pointer;
            font: 600 12px 'Segoe UI',Arial,sans-serif;
            color: #6a7e95
        }

            .cm-substep:hover {
                background: #f1f6fd;
                color: #174d82
            }

            .cm-substep[aria-current='step'] {
                background: #eaf2ff;
                color: #115cbb
            }

        .cm-sidebar-note {
            margin: 17px 10px 4px;
            padding: 13px;
            border-radius: 12px;
            background: #f5f8fc;
            color: #7a8ca1;
            font-size: 12px;
            line-height: 1.65
        }

        .cm-main {
            min-width: 0
        }

        .cm-view-head {
            padding: 21px 25px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 17px;
            margin-bottom: 15px
        }

        .cm-kicker {
            font-size: 11px;
            letter-spacing: 1px;
            color: #1766d1;
            font-weight: 800;
            text-transform: uppercase;
            margin-bottom: 7px
        }

        .cm-view-head h2 {
            margin: 0;
            color: #153758;
            font-size: 23px;
            letter-spacing: -.4px
        }

        .cm-view-head p {
            margin: 8px 0 0;
            font-size: 13px;
            color: #74869b;
            line-height: 1.65
        }

        .cm-main > .card {
            margin-bottom: 0
        }

        .cm-main .card-header h2 {
            font-size: 19px
        }

        .cm-main .module-entry-form, .cm-main .lesson-entry-form, .cm-main .assignment-entry {
            background: #f7f9fd;
            border: 1px solid #e9eff7;
            border-radius: 14px;
            padding: 19px
        }

        .cm-main .module-cards .data-grid tr, .cm-main .lesson-cards .data-grid tr {
            min-height: 105px;
            padding: 16px 18px;
            grid-template-columns: 52px minmax(0,1fr) auto
        }

        .cm-main .module-cards .data-grid td:first-child::before, .cm-main .lesson-cards .data-grid td:first-child::before {
            left: 14px;
            width: 42px;
            height: 42px;
            font-size: 23px
        }

        .cm-main .details-panel {
            border-radius: 14px;
            background: #f8fbff
        }

        .cm-empty {
            background: #fff;
            border: 1px dashed #cbd9ea;
            border-radius: 17px;
            padding: 45px 24px;
            text-align: center;
            color: #6e8198
        }

        .cm-empty-icon {
            font-size: 36px;
            margin-bottom: 14px
        }

        .cm-empty strong {
            display: block;
            font-size: 18px;
            color: #193a5c;
            margin-bottom: 7px
        }

        .cm-empty p {
            font-size: 13px;
            line-height: 1.7;
            max-width: 410px;
            margin: 0 auto
        }

        .cm-next {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            margin-top: 16px;
            padding: 14px 17px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 14px
        }

            .cm-next span {
                color: #8190a1;
                font-size: 12px
            }

            .cm-next button {
                border: 0;
                background: #1766d1;
                color: #fff;
                border-radius: 9px;
                padding: 11px 16px;
                cursor: pointer;
                font-weight: 650
            }
        /* Remove old overlapping tab navigation entirely */
        #instructorCourseTabs, #courseTabHelp {
            display: none !important
        }

        @media(max-width:1100px) {
            .cm-shell {
                grid-template-columns: 215px minmax(0,1fr)
            }

            .cm-main .module-cards .data-grid tr, .cm-main .lesson-cards .data-grid tr {
                grid-template-columns: 48px minmax(0,1fr);
                grid-template-areas: 'icon title' 'icon meta' 'actions actions'
            }

            .cm-main .lesson-cards .data-grid tr {
                grid-template-areas: 'icon title' 'icon meta' 'icon duration' 'actions actions'
            }
        }

        @media(max-width:800px) {
            .cm-shell {
                grid-template-columns: 1fr
            }

            .cm-sidebar {
                position: static;
                display: flex;
                flex-wrap: wrap;
                gap: 6px;
                padding: 12px
            }

            .cm-sidebar-title {
                width: 100%;
                padding: 5px 9px
            }

            .cm-step {
                width: auto;
                flex: 1 1 130px;
                margin: 0;
                padding: 10px
            }

            .cm-nav-group {
                margin: 4px 0
            }

            .cm-parent .cm-nav-chevron {
                margin-left: auto;
                color: #8da1b6;
                font-size: 15px;
                transition: transform .18s
            }

            .cm-parent.cm-parent-open .cm-nav-chevron {
                transform: rotate(180deg)
            }

            .cm-submenu {
                display: none;
                margin: 2px 0 9px 27px;
                padding-left: 14px;
                border-left: 2px solid #e2eaf4
            }

                .cm-submenu.cm-submenu-open {
                    display: block
                }

            .cm-substep {
                width: 100%;
                text-align: left;
                background: transparent;
                border: 0;
                border-radius: 9px;
                padding: 11px 12px;
                margin: 2px 0;
                cursor: pointer;
                font: 600 12px 'Segoe UI',Arial,sans-serif;
                color: #6a7e95
            }

                .cm-substep:hover {
                    background: #f1f6fd;
                    color: #174d82
                }

                .cm-substep[aria-current='step'] {
                    background: #eaf2ff;
                    color: #115cbb
                }

            .cm-sidebar-note {
                width: 100%;
                margin: 5px 0 0
            }

            .courses-workspace .course-list-grid tbody {
                grid-template-columns: 1fr
            }
        }

        @media(max-width:500px) {
            .courses-workspace .page-header {
                padding: 25px 20px
            }

                .courses-workspace .page-header h1 {
                    font-size: 24px
                }

            .cm-view-head {
                padding: 17px
            }

                .cm-view-head h2 {
                    font-size: 20px
                }

            .cm-step {
                flex: 1 1 42%
            }

            .cm-step-number {
                width: 25px;
                height: 25px
            }

            .cm-main .card {
                padding: 15px
            }

            .cm-next {
                flex-direction: column;
                align-items: stretch
            }

                .cm-next button {
                    width: 100%
                }
        }


        .cm-filter-card {
            background: #fff;
            border: 1px solid #e0e9f4;
            border-radius: 16px;
            padding: 22px;
            margin: 0 0 16px;
            box-shadow: 0 5px 20px rgba(20,50,83,.035)
        }

        .cm-filter-title {
            font-size: 16px;
            font-weight: 750;
            color: #173b62;
            margin-bottom: 14px
        }

        .cm-filter-grid {
            display: grid;
            grid-template-columns: repeat(2,minmax(0,1fr));
            gap: 14px
        }

            .cm-filter-grid .field {
                min-width: 0
            }

            .cm-filter-grid label {
                display: block;
                margin-bottom: 7px
            }

        @media(max-width:700px) {
            .cm-filter-grid {
                grid-template-columns: 1fr
            }
        }

        /* Assignment management uses module and assignment action buttons instead of dropdown selectors. */

        /* Compact creation actions and focused editor dialogs */
        .cm-editor-launch {
            border: 0;
            border-radius: 9px;
            background: #1263d6;
            color: white;
            padding: 11px 17px;
            font: 600 13px 'Segoe UI',sans-serif;
            cursor: pointer;
            white-space: nowrap
        }

            .cm-editor-launch:hover {
                background: #0b4fae
            }

        .cm-editor-backdrop {
            position: fixed;
            inset: 0;
            z-index: 10050;
            background: rgba(13,32,59,.57);
            display: none;
            align-items: center;
            justify-content: center;
            padding: 20px;
            overflow: auto
        }

            .cm-editor-backdrop.is-open {
                display: flex
            }

        .cm-editor-dialog {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 22px 65px rgba(0,0,0,.24);
            width: min(100%,580px);
            max-height: calc(100vh - 40px);
            overflow-y: auto;
            padding: 24px
        }

            .cm-editor-dialog.lesson {
                width: min(100%,680px)
            }

        .cm-editor-dialog-head {
            display: flex;
            align-items: start;
            justify-content: space-between;
            gap: 15px;
            border-bottom: 1px solid #e7edf5;
            padding-bottom: 16px;
            margin-bottom: 18px
        }

            .cm-editor-dialog-head h3 {
                font-size: 21px;
                color: #173b62;
                margin: 0 0 4px
            }

            .cm-editor-dialog-head p {
                font-size: 13px;
                color: #6c7c90;
                margin: 0
            }

        .cm-editor-close {
            border: 0;
            background: #f1f5fa;
            border-radius: 8px;
            width: 34px;
            height: 34px;
            font-size: 23px;
            cursor: pointer;
            color: #33465f
        }

        .cm-editor-dialog .module-entry-form, .cm-editor-dialog .lesson-entry-form {
            padding: 0 !important;
            margin: 0 !important;
            background: transparent !important;
            border: 0 !important;
            box-shadow: none !important
        }

            .cm-editor-dialog .form-grid, .cm-editor-dialog .module-entry-form .form-grid {
                display: grid !important;
                grid-template-columns: 1fr 145px !important;
                gap: 14px !important
            }

            .cm-editor-dialog .lesson-entry-form .form-grid {
                grid-template-columns: 1fr 145px !important
            }

        .cm-editor-dialog .field.full {
            grid-column: 1/-1
        }

        .cm-editor-dialog .actions {
            grid-column: 1/-1;
            display: flex;
            justify-content: flex-end;
            gap: 9px;
            margin-top: 12px !important
        }

        body.cm-modal-open {
            overflow: hidden
        }

        @media(max-width:580px) {
            .cm-editor-dialog {
                padding: 17px
            }

                .cm-editor-dialog .form-grid, .cm-editor-dialog .module-entry-form .form-grid, .cm-editor-dialog .lesson-entry-form .form-grid {
                    grid-template-columns: 1fr !important
                }
        }

/* OPTION B — split course workspace, scoped to the selected course */
.courses-workspace:has(.cm-b-workspace)>.page-header{display:none}
.cm-b-workspace{--cm-blue:#1466d8;--cm-border:#e4ebf5;--cm-text:#142f52;color:var(--cm-text)}
.cm-b-top{background:#fff;border:1px solid var(--cm-border);border-radius:18px;padding:23px 27px;margin-bottom:17px;display:flex;align-items:center;justify-content:space-between;gap:18px;box-shadow:0 7px 24px rgba(35,62,96,.04)}
.cm-b-top .course-workspace-header{padding:0!important;border:0!important;margin:0!important;box-shadow:none!important;flex:1;min-width:0}
.cm-b-top .workspace-eyebrow{font-size:12px;letter-spacing:0;color:#607b9c;text-transform:none}
.cm-b-top .course-workspace-header h2{font-size:25px!important;margin:7px 0!important}
.cm-b-top .course-workspace-header p{font-size:14px}
.cm-b-top .course-workspace-header .actions{flex-wrap:wrap}
.cm-b-tabs{display:flex;align-items:center;gap:10px;background:#fff;border:1px solid var(--cm-border);padding:9px 12px;border-radius:16px;margin-bottom:16px;box-shadow:0 5px 20px rgba(35,62,96,.035);overflow-x:auto}
.cm-b-tab{border:0;background:transparent;color:#617a9b;border-radius:12px;padding:13px 19px;font:650 14px 'Segoe UI',sans-serif;cursor:pointer;white-space:nowrap}
.cm-b-tab[aria-selected=true]{background:var(--cm-blue);color:#fff;box-shadow:0 4px 10px rgba(20,102,216,.15)}
.cm-b-tab:hover:not([aria-selected=true]){background:#f1f6ff}
.cm-b-columns{display:grid;grid-template-columns:minmax(260px,29%) minmax(0,1fr);gap:13px;align-items:start}
.cm-b-left,.cm-b-right{background:#fff;border:1px solid var(--cm-border);border-radius:16px;padding:23px;min-height:480px;box-shadow:0 6px 20px rgba(35,62,96,.035);min-width:0}
.cm-b-left>.card,.cm-b-right>.card{border:0!important;box-shadow:none!important;padding:0!important;margin:0!important;background:transparent!important}
.cm-b-left .card-header{align-items:center;margin-bottom:16px}
.cm-b-left .card-header h2{font-size:18px!important}
.cm-b-left .card-header p,.cm-b-left .selected-name,.cm-b-right .selected-name{display:none}
.cm-b-left .module-cards .data-grid tbody{gap:7px!important}
.cm-b-left .module-cards .data-grid tr{min-height:80px!important;padding:14px 12px 14px 62px!important;display:block!important;position:relative;border:1px solid #e8eef6;border-radius:12px}
.cm-b-left .module-cards .data-grid tr:has(th){display:none!important}
.cm-b-left .module-cards .data-grid td:first-child{font-size:13px!important;line-height:1.45}
.cm-b-left .module-cards .data-grid td:first-child::before{left:-49px!important;top:0!important;transform:none!important;width:39px!important;height:39px!important;font-size:22px!important}
.cm-b-left .module-cards .data-grid td:nth-child(2){font-size:11px!important;margin-top:4px}
.cm-b-left .module-cards .data-grid td:last-child{justify-content:flex-start!important;margin-top:8px;gap:5px!important}
.cm-b-left .module-cards .data-grid .btn{padding:6px 9px!important;font-size:11px!important;min-height:30px!important}
.cm-b-left .module-cards .data-grid tr.cm-b-selected{background:#edf4ff;border-color:#cfe1ff}
.cm-b-right .card-header h2{font-size:20px!important}
.cm-b-right .lesson-cards .data-grid tbody{gap:8px!important}
.cm-b-right .lesson-cards .data-grid tr{min-height:85px!important;padding:16px 16px 16px 70px!important;display:block!important;position:relative}
.cm-b-right .lesson-cards .data-grid tr:has(th){display:none!important}
.cm-b-right .lesson-cards .data-grid td:first-child{font-size:15px!important}
.cm-b-right .lesson-cards .data-grid td:first-child::before{left:-53px!important;top:2px!important;transform:none!important;width:40px!important;height:40px!important}
.cm-b-right .lesson-cards .data-grid td:nth-child(2),.cm-b-right .lesson-cards .data-grid td:nth-child(3){display:inline-block;margin:5px 12px 0 0}
.cm-b-right .lesson-cards .data-grid td:last-child{justify-content:flex-start!important;margin-top:10px;gap:7px!important}
.cm-b-right .lesson-cards .data-grid .btn{padding:8px 11px!important;min-height:32px!important}
.cm-b-right .assignment-list .data-grid tr{padding:15px!important}
.cm-b-empty{border:1px dashed #cfdaea;border-radius:13px;padding:55px 20px;text-align:center;color:#71849c;font-size:14px;line-height:1.7}
.cm-b-empty strong{display:block;font-size:17px;color:#19395c;margin-bottom:7px}
.cm-b-section{display:none}.cm-b-section.cm-b-visible{display:block}
.cm-b-right .cm-b-section>.card{padding:0!important;border:0!important;box-shadow:none!important}
.cm-b-right .assignment-entry{margin-top:15px}
.cm-b-left .cm-editor-launch,.cm-b-right .cm-editor-launch{font-size:12px;padding:10px 12px}
@media(max-width:900px){.cm-b-columns{grid-template-columns:1fr}.cm-b-left,.cm-b-right{min-height:0}.cm-b-left .module-cards .data-grid tbody{display:grid;grid-template-columns:repeat(auto-fit,minmax(230px,1fr))}}
@media(max-width:600px){.cm-b-top{padding:16px;display:block}.cm-b-top .course-workspace-header{display:block}.cm-b-tabs{gap:4px;padding:7px}.cm-b-tab{padding:11px 12px;font-size:12px}.cm-b-left,.cm-b-right{padding:15px}.cm-b-left .module-cards .data-grid tbody{grid-template-columns:1fr}}


/* OPTION B POLISH — consistent spacing, aligned header actions, readable rows */
.cm-b-workspace { line-height:1.5; }
.cm-b-top { padding:26px 30px; }
.cm-b-top .course-workspace-header { display:flex !important; align-items:center !important; justify-content:space-between !important; gap:24px !important; width:100%; }
.cm-b-top .course-workspace-header > div:first-child { flex:1 1 auto; min-width:0; }
.cm-b-top .course-workspace-header > .actions { flex:0 0 auto; display:flex; align-items:center !important; justify-content:flex-end !important; gap:10px; margin-left:auto; flex-wrap:nowrap !important; }
.cm-b-top .course-workspace-header .btn { display:inline-flex; align-items:center; justify-content:center; white-space:nowrap; margin:0; min-height:42px; }
.cm-b-top .course-workspace-header .course-status { white-space:nowrap; }
.cm-b-tabs { margin-top:0; margin-bottom:18px; }
.cm-b-columns { gap:18px; }
.cm-b-left,.cm-b-right { padding:26px; }
.cm-b-left .card-header,.cm-b-right .card-header { gap:14px; margin-bottom:22px; }
.cm-b-left .module-cards .data-grid tbody,.cm-b-right .lesson-cards .data-grid tbody { gap:12px !important; }
/* Each item has a dedicated title, metadata and actions row; no touching text. */
.cm-b-left .module-cards .data-grid tr,
.cm-b-right .lesson-cards .data-grid tr { display:flex !important; flex-direction:column; align-items:stretch; gap:0; min-height:0 !important; padding:17px 17px 17px 72px !important; position:relative; }
.cm-b-left .module-cards .data-grid tr:has(th),
.cm-b-right .lesson-cards .data-grid tr:has(th) { display:none !important; }
.cm-b-left .module-cards .data-grid td,
.cm-b-right .lesson-cards .data-grid td { display:block !important; width:100%; min-width:0; position:static !important; margin:0 !important; line-height:1.55; }
.cm-b-left .module-cards .data-grid td:first-child,
.cm-b-right .lesson-cards .data-grid td:first-child { padding:0 0 7px !important; font-size:15px !important; font-weight:700; overflow-wrap:anywhere; }
.cm-b-left .module-cards .data-grid td:nth-child(2),
.cm-b-right .lesson-cards .data-grid td:nth-child(2),
.cm-b-right .lesson-cards .data-grid td:nth-child(3) { display:block !important; padding:0 0 5px !important; font-size:12px !important; color:#71839c; }
.cm-b-left .module-cards .data-grid td:first-child::before,
.cm-b-right .lesson-cards .data-grid td:first-child::before { position:absolute !important; left:16px !important; top:17px !important; transform:none !important; width:40px !important; height:40px !important; }
.cm-b-left .module-cards .data-grid td:last-child,
.cm-b-right .lesson-cards .data-grid td:last-child { display:flex !important; flex-wrap:wrap; align-items:center; justify-content:flex-start !important; gap:8px !important; padding:13px 0 0 !important; margin-top:11px !important; border-top:1px solid #edf1f6 !important; }
.cm-b-left .module-cards .data-grid .btn,
.cm-b-right .lesson-cards .data-grid .btn { margin:0 !important; }
.cm-b-left .module-cards .data-grid tr:has(td:only-child),
.cm-b-right .lesson-cards .data-grid tr:has(td:only-child) { padding:20px !important; }
.cm-b-left .module-cards .data-grid tr:has(td:only-child) td,
.cm-b-right .lesson-cards .data-grid tr:has(td:only-child) td { padding:0 !important; }
@media(max-width:1100px) {
 .cm-b-top .course-workspace-header { align-items:flex-start !important; }
 .cm-b-top .course-workspace-header > .actions { flex-wrap:wrap !important; max-width:48%; }
}
@media(max-width:700px) {
 .cm-b-top { padding:20px; }
 .cm-b-top .course-workspace-header { flex-direction:column !important; align-items:stretch !important; gap:16px !important; }
 .cm-b-top .course-workspace-header > .actions { margin-left:0; max-width:none; justify-content:flex-start !important; }
 .cm-b-columns { gap:14px; }
 .cm-b-left,.cm-b-right { padding:18px; }
}
@media(max-width:420px) {
 .cm-b-top .course-workspace-header > .actions { flex-wrap:wrap !important; }
 .cm-b-top .course-workspace-header .btn { flex:1 1 auto; }
 .cm-b-left .module-cards .data-grid tr,.cm-b-right .lesson-cards .data-grid tr { padding-right:12px !important; }
}

    
/* FINAL LAYOUT CORRECTION: explicit grid placement prevents inherited styles from collapsing content. */
.cm-b-top .course-workspace-header {
 display:grid !important; grid-template-columns:minmax(0,1fr) auto !important;
 align-items:center !important; justify-content:initial !important;
 column-gap:30px !important; width:100% !important; box-sizing:border-box !important;
}
.cm-b-top .course-workspace-header > div:first-child {grid-column:1 !important; min-width:0 !important;}
.cm-b-top .course-workspace-header > div.actions {
 grid-column:2 !important; display:flex !important; flex-direction:row !important;
 justify-content:flex-end !important; align-items:center !important;
 align-self:center !important; gap:12px !important;
 margin:0 !important; padding:0 !important; width:max-content !important;
 max-width:none !important; position:static !important; float:none !important;
}
.cm-b-top .course-workspace-header > div.actions > * { flex:0 0 auto !important; margin:0 !important; }
.cm-b-top .course-workspace-header .btn { min-height:42px !important; padding:10px 17px !important; }
/* Separate the lesson title, order, duration and action buttons into predictable rows. */
.cm-b-right .lesson-cards table.data-grid tbody tr:not(:has(th)) {
 display:grid !important; grid-template-columns:minmax(0,1fr) !important;
 grid-template-areas:'title' 'order' 'duration' 'actions' !important;
 align-content:start !important; justify-items:stretch !important;
 row-gap:9px !important; column-gap:0 !important;
 padding:18px 18px 18px 75px !important; min-height:0 !important;
 height:auto !important; box-sizing:border-box !important;
}
.cm-b-right .lesson-cards table.data-grid tbody tr:not(:has(th)) > td {
 display:block !important; width:auto !important; height:auto !important;
 min-width:0 !important; padding:0 !important; margin:0 !important;
 line-height:1.55 !important; align-self:start !important;
 float:none !important; position:static !important;
}
.cm-b-right .lesson-cards table.data-grid tbody tr:not(:has(th)) > td:nth-child(1) {grid-area:title !important;font-size:16px !important;font-weight:700 !important;}
.cm-b-right .lesson-cards table.data-grid tbody tr:not(:has(th)) > td:nth-child(2) {grid-area:order !important;font-size:13px !important;}
.cm-b-right .lesson-cards table.data-grid tbody tr:not(:has(th)) > td:nth-child(3) {grid-area:duration !important;font-size:13px !important;}
.cm-b-right .lesson-cards table.data-grid tbody tr:not(:has(th)) > td:nth-child(4) {
 grid-area:actions !important; display:flex !important; flex-wrap:wrap !important;
 align-items:center !important; justify-content:flex-start !important;
 gap:10px !important; margin-top:7px !important; padding-top:13px !important;
 border-top:1px solid #e9eff7 !important;
}
.cm-b-right .lesson-cards table.data-grid tbody tr:not(:has(th)) > td:first-child::before {
 left:17px !important; top:19px !important; transform:none !important;
}
@media(max-width:850px) {
 .cm-b-top .course-workspace-header {grid-template-columns:minmax(0,1fr) !important;row-gap:18px !important;}
 .cm-b-top .course-workspace-header > div.actions {grid-column:1 !important;justify-content:flex-start !important;flex-wrap:wrap !important;width:auto !important;}
}


/* FINAL CLICKABLE MODULE WORKSPACE — replaces conflicting legacy layout */
.cm-b-top .course-workspace-header{display:grid!important;grid-template-columns:minmax(0,1fr) auto!important;gap:24px!important;align-items:center!important;width:100%!important}
.cm-b-top .course-workspace-header>div:first-child{grid-column:1!important;min-width:0!important}
.cm-b-top .course-workspace-header>.actions{grid-column:2!important;display:flex!important;justify-content:flex-end!important;align-items:center!important;gap:10px!important;flex-wrap:wrap!important;margin:0!important;width:auto!important;max-width:none!important}
.cm-b-columns{grid-template-columns:minmax(250px,29%) minmax(0,1fr)!important;gap:18px!important}
.cm-b-left,.cm-b-right{padding:24px!important;min-width:0!important}
.cm-b-left .module-cards .data-grid tbody,.cm-b-right .lesson-cards .data-grid tbody{gap:12px!important}
.cm-b-left .module-cards .data-grid tr:not(:has(th)):not(:has(td:only-child)){display:flex!important;flex-direction:column!important;gap:7px!important;align-items:stretch!important;padding:16px!important;min-height:0!important;cursor:pointer!important;border:1px solid #e0e9f5!important;border-radius:12px!important;transition:background .15s,border-color .15s}
.cm-b-left .module-cards .data-grid tr:not(:has(th)):not(:has(td:only-child)):hover{background:#f5f9ff!important;border-color:#a8c9f6!important}
.cm-b-left .module-cards .data-grid tr.cm-b-selected{background:#edf4ff!important;border-color:#7aadef!important;box-shadow:inset 4px 0 #1466d8!important}
.cm-b-left .module-cards .data-grid td{display:block!important;position:static!important;width:100%!important;margin:0!important;padding:0!important;line-height:1.55!important}
.cm-b-left .module-cards .data-grid td:first-child{font-size:14px!important;font-weight:700!important;padding-bottom:3px!important}
.cm-b-left .module-cards .data-grid td:first-child::before{display:none!important}
.cm-b-left .module-cards .data-grid td:nth-child(2){font-size:12px!important;color:#6e8097!important}
.cm-b-left .module-cards .data-grid td:last-child{display:flex!important;gap:8px!important;flex-wrap:wrap!important;justify-content:flex-start!important;border-top:1px solid #e4ebf5!important;margin-top:7px!important;padding-top:10px!important}
.cm-b-left .module-cards .data-grid td:last-child .btn{margin:0!important}
.cm-b-left .module-cards .data-grid td:last-child input[value="Lessons"]{display:none!important}
.cm-b-left .module-cards .data-grid tr:focus-visible{outline:3px solid #93c5fd;outline-offset:2px}
.cm-b-right .lesson-cards .data-grid tr:not(:has(th)):not(:has(td:only-child)){display:flex!important;flex-direction:column!important;align-items:stretch!important;gap:9px!important;padding:18px!important;min-height:0!important}
.cm-b-right .lesson-cards .data-grid td{display:block!important;position:static!important;width:100%!important;margin:0!important;padding:0!important;line-height:1.55!important}
.cm-b-right .lesson-cards .data-grid td:first-child{font-size:16px!important;font-weight:700!important}
.cm-b-right .lesson-cards .data-grid td:first-child::before{display:none!important}
.cm-b-right .lesson-cards .data-grid td:nth-child(2),.cm-b-right .lesson-cards .data-grid td:nth-child(3){font-size:12px!important;color:#70829a!important}
.cm-b-right .lesson-cards .data-grid td:last-child{display:flex!important;flex-wrap:wrap!important;gap:9px!important;justify-content:flex-start!important;border-top:1px solid #e7eef7!important;margin-top:5px!important;padding-top:12px!important}
.cm-b-right .lesson-cards .data-grid td:last-child .btn{margin:0!important}
.cm-b-hint{font-size:12px;color:#72849b;margin:0 0 15px;line-height:1.5}
.cm-b-empty strong{display:block;margin-bottom:8px}
@media(max-width:950px){.cm-b-columns{grid-template-columns:1fr!important}.cm-b-left,.cm-b-right{min-height:0!important}}
@media(max-width:750px){.cm-b-top .course-workspace-header{grid-template-columns:1fr!important}.cm-b-top .course-workspace-header>.actions{grid-column:1!important;justify-content:flex-start!important}.cm-b-left,.cm-b-right{padding:17px!important}}


/* COURSE WORKSPACE HEADER: keep actions at the far right */
.cm-b-top{display:block!important;width:100%!important;}
.cm-b-top #MainContent_pnlCourseWorkspace{width:100%!important;}
.cm-b-top .course-workspace-header{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;gap:24px!important;}
.cm-b-top .course-workspace-header>div:first-child{flex:1 1 auto!important;min-width:0!important;}
.cm-b-top .course-workspace-header>div.actions{display:flex!important;flex:0 0 auto!important;margin-left:auto!important;justify-content:flex-end!important;align-items:center!important;gap:12px!important;width:auto!important;}
@media(max-width:850px){.cm-b-top .course-workspace-header{flex-direction:column!important;align-items:stretch!important;}.cm-b-top .course-workspace-header>div.actions{margin-left:0!important;justify-content:flex-start!important;flex-wrap:wrap!important;}}
</style>

</asp:Content>

<asp:Content ID="CoursesContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <!-- =====================================
         EXISTING HIDDEN FIELDS
         ===================================== -->

    <asp:HiddenField ID="hfCourseID" runat="server" />
    <asp:HiddenField ID="hfModuleID" runat="server" />
    <asp:HiddenField ID="hfEditModuleID" runat="server" />
    <asp:HiddenField ID="hfEditLessonID" runat="server" />
    <asp:HiddenField ID="hfMaterialLessonID" runat="server" />
    <asp:HiddenField ID="hfGradeSubmissionID" runat="server" />
    <asp:HiddenField ID="hfEditAssignmentID" runat="server" />
    <asp:HiddenField ID="hfViewAssignmentID" runat="server" />

    <div class="courses-workspace">

        <!-- =====================================
             PAGE HEADER
             ===================================== -->

        <div class="page-header">
            <h1>Course Manager</h1>
            <p>
                Create and organize modules, lessons, assignments,
                and learning materials for your assigned courses.
           
           
            </p>
        </div>

        <asp:Label ID="lblMessage"
            runat="server"
            CssClass="message" />

        <!-- =====================================
             DESIGN C - ASSIGNED COURSES
             ===================================== -->

        <asp:Panel ID="pnlCourseList"
            runat="server"
            CssClass="card">

            <div class="course-list-header">
                <div>
                    <h2>My Courses</h2>
                    <p>
                        Manage your course content and publishing status.
                   
                   
                    </p>
                </div>

                <span class="course-list-label">Assigned Courses
                </span>
            </div>



            <div class="course-search-wrapper">

                <svg class="course-search-icon"
                    xmlns="http://www.w3.org/2000/svg"
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="2"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    aria-hidden="true">

                    <circle cx="11" cy="11" r="8" />
                    <path d="m21 21-4.35-4.35" />

                </svg>

                <input type="search"
                    id="instructorCoursesSearch"
                    class="form-control"
                    placeholder="Search course ID or title..."
                    aria-label="Search assigned courses"
                    oninput="filterInstructorCourses()" />

            </div>

            <div id="instructorCoursesNoMatch"
                class="course-search-empty">
                No courses match your search.
           
           
            </div>



            <div class="course-list-scroll">

                <asp:GridView ID="gvCourses"
                    runat="server"
                    AutoGenerateColumns="false"
                    CssClass="course-list-grid"
                    GridLines="None"
                    ShowHeader="false"
                    OnRowCommand="gvCourses_RowCommand"
                    EmptyDataText="No assigned courses found.">

                    <Columns>



                        <asp:BoundField
                            DataField="CourseID"
                            HeaderText="ID" />



                        <asp:TemplateField HeaderText="Course">
                            <ItemTemplate>

                                <div>
                                    <%# Eval("CourseTitle") %>
                                </div>

                                <div style="font-size: 11px; color: #8a9aab; font-weight: 500; margin-top: 4px;">
                                    Course #<%# Eval("CourseID") %>
                                </div>

                            </ItemTemplate>
                        </asp:TemplateField>



                        <asp:BoundField
                            DataField="CourseDescription"
                            HeaderText="Description" />



                        <asp:TemplateField HeaderText="Publishing">
                            <ItemTemplate>

                                <span class='<%# Convert.ToBoolean(Eval("CoursePublished"))
                                    ? "course-status published"
                                    : "course-status unpublished" %>'>

                                    <%# Convert.ToBoolean(Eval("CoursePublished"))
                                        ? "Published"
                                        : "Unpublished" %>

                                </span>

                            </ItemTemplate>
                        </asp:TemplateField>



                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>



                                <asp:Button
                                    runat="server"
                                    Text='<%# Convert.ToBoolean(Eval("CoursePublished"))
                                        ? "Unpublish"
                                        : "Publish" %>'
                                    CssClass="btn course-publish-btn"
                                    CausesValidation="false"
                                    CommandName='<%# Convert.ToBoolean(Eval("CoursePublished"))
                                        ? "UnpublishCourse"
                                        : "PublishCourse" %>'
                                    CommandArgument='<%# Eval("CourseID") %>'
                                    OnClientClick="return confirm('Change the publication status of this course?');" />


                                <asp:Button
                                    runat="server"
                                    Text="Manage Course →"
                                    CssClass="btn course-manage-btn"
                                    CausesValidation="false"
                                    CommandName="SelectCourse"
                                    CommandArgument='<%# Eval("CourseID") %>' />

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </asp:Panel>

        <!-- =====================================
             SELECTED COURSE WORKSPACE
             ===================================== -->

        <asp:Panel ID="pnlCourseWorkspace"
            runat="server"
            Visible="false">

            <div class="course-workspace-header">

                <div>
                    <span class="workspace-eyebrow">COURSE MANAGEMENT
                    </span>

                    <h2>
                        <asp:Label ID="lblWorkspaceCourse"
                            runat="server" />
                    </h2>

                    <p>
                        Manage modules, lessons, assignments, and learning
                        materials for this course.
                   
                   
                    </p>
                </div>

                <div class="actions" style="align-items: center; justify-content: flex-end;">
                    <asp:Label ID="lblWorkspacePublishStatus" runat="server" CssClass="course-status" />
                    <asp:Button ID="btnWorkspacePublish" runat="server"
                        CssClass="btn course-publish-btn"
                        CausesValidation="false"
                        OnClick="btnWorkspacePublish_Click"
                        OnClientClick="return confirm('Change the publication status of this course?');" />

                    <asp:Button ID="btnBackToCourses"
                        runat="server"
                        Text="← Back to Courses"
                        CssClass="btn btn-secondary"
                        CausesValidation="false"
                        OnClick="btnBackToCourses_Click" />
                </div>

            </div>

        </asp:Panel>

        <!-- =====================================
             MODULES
             ===================================== -->

        <!-- OPTION A: visual navigation only. Existing ASP.NET panels and handlers stay intact. -->
        <div id="instructorCourseTabs" class="course-tabbar" role="tablist" aria-label="Course management sections" style="display: none">
            <button type="button" class="course-tab" role="tab" data-course-tab="modules" aria-selected="true">Modules</button>
            <button type="button" class="course-tab" role="tab" data-course-tab="lessons" aria-selected="false">Lessons &amp; Materials</button>
            <button type="button" class="course-tab" role="tab" data-course-tab="assignments" aria-selected="false">Assignments</button>
            <button type="button" class="course-tab" role="tab" data-course-tab="submissions" aria-selected="false">Submissions &amp; Grading</button>
        </div>
        <div id="courseTabHelp" class="course-tab-help" role="status" aria-live="polite"></div>

        <asp:Panel ID="pnlModules"
            runat="server"
            Visible="false"
            CssClass="card">

            <div class="card-header">
                <div>
                    <h2>Modules</h2>
                    <p>Create and organize course modules.</p>
                </div>

                <asp:Label ID="lblSelectedCourse"
                    runat="server"
                    CssClass="selected-name" />
            </div>



            <div class="module-entry-form">
                <div class="form-grid">

                    <div class="field">
                        <label>Module Title</label>

                        <asp:TextBox ID="txtModuleTitle"
                            runat="server"
                            CssClass="form-control"
                            MaxLength="150"
                            placeholder="Enter module title"
                            onkeydown="if (event.key === 'Enter') { event.preventDefault(); return false; }" />
                    </div>

                    <div class="field">
                        <label>Module Order</label>

                        <asp:TextBox ID="txtModuleOrder"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            Text="1" />
                    </div>

                    <div class="actions">

                        <asp:Button ID="btnAddModule"
                            runat="server"
                            Text="Add Module"
                            CssClass="btn"
                            CausesValidation="false"
                            OnClick="btnAddModule_Click" />

                        <asp:Button ID="btnCancelModuleEdit"
                            runat="server"
                            Text="Cancel Edit"
                            CssClass="btn btn-secondary"
                            CausesValidation="false"
                            Visible="false"
                            OnClick="btnAddModule_Click" />

                    </div>
                </div>
            </div>


            <div class="table-scroll module-cards">

                <asp:GridView ID="gvModules"
                    runat="server"
                    AutoGenerateColumns="false"
                    CssClass="data-grid"
                    GridLines="None"
                    OnRowCommand="gvModules_RowCommand"
                    EmptyDataText="No modules found.">

                    <Columns>

                        <asp:BoundField
                            DataField="ModuleTitle"
                            HeaderText="Module" />

                        <asp:BoundField
                            DataField="ModuleOrder"
                            HeaderText="Order" />

                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>

                                <asp:Button
                                    runat="server"
                                    Text="Lessons"
                                    CssClass="btn btn-small"
                                    CausesValidation="false"
                                    CommandName="SelectModule"
                                    CommandArgument='<%# Eval("ModuleID") %>' />

                                <asp:Button
                                    runat="server"
                                    Text="Edit"
                                    CssClass="btn btn-secondary btn-small"
                                    CausesValidation="false"
                                    CommandName="EditModule"
                                    CommandArgument='<%# Eval("ModuleID") %>' />

                                <asp:Button
                                    runat="server"
                                    Text="Delete"
                                    CssClass="btn btn-danger btn-small"
                                    CausesValidation="false"
                                    CommandName="DeleteModule"
                                    CommandArgument='<%# Eval("ModuleID") %>'
                                    OnClientClick="return confirm('Delete this module?');" />

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </asp:Panel>

        <!-- =====================================
             LESSONS
             ===================================== -->

        <asp:Panel ID="pnlLessons"
            runat="server"
            Visible="false"
            CssClass="card">

            <div class="card-header">
                <div>
                    <h2>Lessons</h2>
                    <p>Manage learning content for this module.</p>
                </div>

                <asp:Label ID="lblSelectedModule"
                    runat="server"
                    CssClass="selected-name" />
            </div>


            <div class="lesson-entry-form">
                <div class="form-grid lesson-form">

                    <div class="field">
                        <label>Lesson Title</label>

                        <asp:TextBox ID="txtLessonTitle"
                            runat="server"
                            CssClass="form-control"
                            MaxLength="150"
                            placeholder="Enter lesson title" />
                    </div>

                    <div class="field">
                        <label>Lesson Order</label>

                        <asp:TextBox ID="txtLessonOrder"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            Text="1" />
                    </div>

                    <div class="field">
                        <label>Duration (minutes)</label>

                        <asp:TextBox ID="txtDuration"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            Text="1" />
                    </div>

                    <div class="field full">
                        <label>Lesson Description / Content</label>

                        <asp:TextBox ID="txtLessonDescription"
                            runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="5"
                            placeholder="Enter lesson content" />
                    </div>

                </div>


                <div class="actions">

                    <asp:Button ID="btnAddLesson"
                        runat="server"
                        Text="Add Lesson"
                        CssClass="btn"
                        CausesValidation="false"
                        OnClick="btnAddLesson_Click" />

                    <asp:Button ID="btnCancelLessonEdit"
                        runat="server"
                        Text="Cancel Edit"
                        CssClass="btn btn-secondary"
                        CausesValidation="false"
                        Visible="false"
                        OnClick="btnAddLesson_Click" />

                </div>
            </div>


            <div class="table-scroll lesson-cards">

                <asp:GridView ID="gvLessons"
                    runat="server"
                    AutoGenerateColumns="false"
                    CssClass="data-grid"
                    GridLines="None"
                    OnRowCommand="gvLessons_RowCommand"
                    EmptyDataText="No lessons found.">

                    <Columns>

                        <asp:BoundField
                            DataField="LessonTitle"
                            HeaderText="Lesson" />

                        <asp:BoundField
                            DataField="LessonOrder"
                            HeaderText="Order" />

                        <asp:BoundField
                            DataField="DurationMinutes"
                            HeaderText="Minutes" />

                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>

                                <asp:Button
                                    runat="server"
                                    Text="Details / Materials"
                                    CssClass="btn btn-secondary btn-small"
                                    CausesValidation="false"
                                    CommandName="LessonDetails"
                                    CommandArgument='<%# Eval("LessonID") %>' />

                                <asp:Button
                                    runat="server"
                                    Text="Edit"
                                    CssClass="btn btn-small"
                                    CausesValidation="false"
                                    CommandName="EditLesson"
                                    CommandArgument='<%# Eval("LessonID") %>' />

                                <asp:Button
                                    runat="server"
                                    Text="Delete"
                                    CssClass="btn btn-danger btn-small"
                                    CausesValidation="false"
                                    CommandName="DeleteLesson"
                                    CommandArgument='<%# Eval("LessonID") %>'
                                    OnClientClick="return confirm('Delete this lesson?');" />

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

            <!-- =====================================
                 LESSON DETAILS
                 ===================================== -->

            <asp:Panel ID="pnlLessonDetails"
                runat="server"
                Visible="false"
                CssClass="details-panel">

                <div class="card-header">

                    <h3>Lesson Details</h3>

                    <asp:Button ID="btnCloseLessonDetails"
                        runat="server"
                        Text="Close"
                        CssClass="btn btn-secondary btn-small"
                        CausesValidation="false"
                        OnClick="btnAddLesson_Click" />

                </div>

                <h3>
                    <asp:Label ID="lblDetailTitle"
                        runat="server" />
                </h3>

                <div class="details-meta">
                    <asp:Label ID="lblDetailMeta"
                        runat="server" />
                </div>

                <div class="details-description">
                    <asp:Literal ID="litDetailDescription"
                        runat="server" />
                </div>

                <!-- =================================
                     LEARNING MATERIALS
                     ================================= -->

                <div class="details-panel"
                    style="margin-top: 24px;">

                    <h3>Learning Materials</h3>

                    <p class="upload-help">
                        Upload multiple PDF, DOCX, or PPTX
                        files for this lesson.
                   
                   
                    </p>


                    <div class="upload-area">

                        <strong>Select files</strong>

                        <asp:FileUpload ID="fuLearningMaterials"
                            runat="server"
                            AllowMultiple="true"
                            accept=".pdf,.docx,.pptx" />

                        <div class="upload-help">
                            Maximum 10 MB per file.
                            You can select multiple files.
                       
                       
                        </div>

                    </div>

                    <asp:Button ID="btnUploadMaterials"
                        runat="server"
                        Text="Upload Materials"
                        CssClass="btn"
                        CausesValidation="false"
                        OnClick="btnUploadMaterials_Click" />

                    <asp:Label ID="lblMaterialMessage"
                        runat="server"
                        CssClass="message" />



                    <h3 style="margin-top: 25px;">Uploaded Materials
                    </h3>

                    <div class="table-scroll">

                        <asp:GridView ID="gvLessonMaterials"
                            runat="server"
                            AutoGenerateColumns="false"
                            CssClass="data-grid"
                            GridLines="None"
                            EmptyDataText="No materials uploaded yet."
                            OnRowCommand="gvLessonMaterials_RowCommand">

                            <Columns>

                                <asp:BoundField
                                    DataField="FileName"
                                    HeaderText="File Name" />

                                <asp:BoundField
                                    DataField="FileSize"
                                    HeaderText="Size (Bytes)" />

                                <asp:BoundField
                                    DataField="UploadedAt"
                                    HeaderText="Uploaded"
                                    DataFormatString="{0:MMM dd, yyyy hh:mm tt}" />

                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>

                                        <asp:Button
                                            runat="server"
                                            Text="Download"
                                            CssClass="btn btn-small"
                                            CausesValidation="false"
                                            CommandName="DownloadMaterial"
                                            CommandArgument='<%# Eval("MaterialID") %>' />

                                        <asp:Button
                                            runat="server"
                                            Text="Delete"
                                            CssClass="btn btn-danger btn-small"
                                            CausesValidation="false"
                                            CommandName="DeleteMaterial"
                                            CommandArgument='<%# Eval("MaterialID") %>'
                                            OnClientClick="return confirm('Delete this material?');" />

                                    </ItemTemplate>
                                </asp:TemplateField>

                            </Columns>

                        </asp:GridView>

                    </div>

                </div>

            </asp:Panel>

        </asp:Panel>

        <!-- MODULE ASSIGNMENTS: visible after selecting a module -->
        <asp:Panel ID="pnlAssignments" runat="server" Visible="false" CssClass="card">
            <div class="card-header">
                <div>
                    <h2>Module Assignments</h2>
                    <p>Create and manage assignments for the selected module.</p>
                </div>
                <asp:Label ID="lblAssignmentModule" runat="server" CssClass="selected-name" />
            </div>
            <div class="assignment-entry">
                <div class="assignment-fields">
                    <div class="field">
                        <label>Assignment Title</label>
                        <asp:TextBox ID="txtAssignmentTitle" runat="server" CssClass="form-control" MaxLength="150" placeholder="Assignment title" />
                    </div>
                    <div class="field">
                        <label>Maximum Score</label>
                        <asp:TextBox ID="txtAssignmentMaxScore" runat="server" CssClass="form-control" TextMode="Number" Text="100" />
                    </div>
                    <div class="field full">
                        <label>Instructions</label>
                        <asp:TextBox ID="txtAssignmentDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Explain what students should submit" />
                    </div>
                    <div class="field">
                        <label>Due Date and Time (server local time)</label>
                        <asp:TextBox ID="txtAssignmentDueDate" runat="server" CssClass="form-control" TextMode="DateTimeLocal" />
                    </div>
                </div>
                <div class="actions" style="margin-top: 16px">
                    <asp:Button ID="btnSaveAssignment" runat="server" Text="Add Assignment" CssClass="btn" CausesValidation="false" OnClick="btnSaveAssignment_Click" />
                    <asp:Button ID="btnCancelAssignment" runat="server" Text="Cancel Edit" CssClass="btn btn-secondary" CausesValidation="false" Visible="false" OnClick="btnCancelAssignment_Click" />
                </div>
            </div>
            <div class="table-scroll assignment-list">
                <asp:GridView ID="gvAssignments" runat="server" AutoGenerateColumns="false" CssClass="data-grid" GridLines="None" EmptyDataText="No assignments for this module yet." OnRowCommand="gvAssignments_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="AssignmentTitle" HeaderText="Assignment" HtmlEncode="true" />
                        <asp:BoundField DataField="DueDate" HeaderText="Deadline" DataFormatString="{0:MMM dd, yyyy hh:mm tt}" HtmlEncode="true" NullDisplayText="No deadline" />
                        <asp:BoundField DataField="MaxScore" HeaderText="Points" DataFormatString="{0:0.##}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button runat="server" Text="Edit" CssClass="btn btn-secondary btn-small" CausesValidation="false" CommandName="EditAssignment" CommandArgument='<%# Eval("AssignmentID") %>' OnClientClick="sessionStorage.removeItem('cm-open-editor');" />
                                <asp:Button runat="server" Text="Submissions" CssClass="btn btn-small" CausesValidation="false" CommandName="ViewSubmissions" CommandArgument='<%# Eval("AssignmentID") %>' />
                                <asp:Button runat="server" Text="Delete" CssClass="btn btn-danger btn-small" CausesValidation="false" CommandName="DeleteAssignment" CommandArgument='<%# Eval("AssignmentID") %>' OnClientClick="return confirm('Delete this assignment? Deletion is blocked if students submitted work.');" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            <asp:Panel ID="pnlAssignmentSubmissions" runat="server" Visible="false" CssClass="details-panel">
                <div class="card-header">
                    <h3>Student Submissions</h3>
                    <asp:Button ID="btnCloseAssignmentSubmissions" runat="server" Text="Close" CssClass="btn btn-secondary btn-small" CausesValidation="false" OnClick="btnCloseAssignmentSubmissions_Click" />
                </div>
                <asp:Label ID="lblSubmissionAssignment" runat="server" CssClass="selected-name" />
                <div class="table-scroll" style="margin-top: 15px">
                    <asp:GridView ID="gvAssignmentSubmissions" runat="server" AutoGenerateColumns="false" CssClass="data-grid" GridLines="None" EmptyDataText="No submissions yet." OnRowCommand="gvAssignmentSubmissions_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="StudentName" HeaderText="Student" HtmlEncode="true" />
                            <asp:BoundField DataField="SubmittedAt" HeaderText="Submitted" DataFormatString="{0:MMM dd, yyyy hh:mm tt}" />
                            <asp:TemplateField HeaderText="Grade">
                                <ItemTemplate><%# Eval("Grade") == DBNull.Value ? "Pending" : string.Format(System.Globalization.CultureInfo.InvariantCulture, "{0:0.##}", Eval("Grade")) %></ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Feedback" HeaderText="Feedback" HtmlEncode="true" NullDisplayText="—" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button runat="server" Text="Download" CssClass="btn btn-small" CausesValidation="false" CommandName="DownloadSubmission" CommandArgument='<%# Eval("SubmissionID") %>' />
                                    <asp:Button runat="server" Text="Grade / Feedback" CssClass="btn btn-secondary btn-small" CausesValidation="false" CommandName="GradeSubmission" CommandArgument='<%# Eval("SubmissionID") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                <asp:Panel ID="pnlGradeSubmission" runat="server" Visible="false" CssClass="details-panel">
                    <h3>Grade submission —
                       
                        <asp:Label ID="lblGradeStudent" runat="server" /></h3>
                    <div class="form-grid">
                        <div class="field">
                            <label>
                                Grade (0 to
                               
                                <asp:Label ID="lblGradeMaxScore" runat="server" />)</label><asp:TextBox ID="txtSubmissionGrade" runat="server" CssClass="form-control" TextMode="Number" step="0.01" min="0" />
                        </div>
                        <div class="field full">
                            <label>Feedback</label><asp:TextBox ID="txtSubmissionFeedback" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="2000" />
                        </div>
                    </div>
                    <div class="actions">
                        <asp:Button ID="btnSaveSubmissionGrade" runat="server" Text="Save Grade" CssClass="btn" CausesValidation="false" OnClick="btnSaveSubmissionGrade_Click" />
                        <asp:Button ID="btnCancelSubmissionGrade" runat="server" Text="Cancel" CssClass="btn btn-secondary" CausesValidation="false" OnClick="btnCancelSubmissionGrade_Click" />
                    </div>
                </asp:Panel>
            </asp:Panel>
        </asp:Panel>

    </div>

    <!-- =====================================
         EXISTING COURSE SEARCH
         ===================================== -->

    <script type="text/javascript">

        function filterInstructorCourses() {

            var input = document.getElementById(
                'instructorCoursesSearch'
            );

            var table = document.getElementById(
                '<%= gvCourses.ClientID %>'
            );

            var empty = document.getElementById(
                'instructorCoursesNoMatch'
            );

            if (!input || !table)
                return;

            var query = input.value.toLowerCase().trim();

            var rows = table.querySelectorAll('tr');

            var visible = 0;

            for (var i = 0; i < rows.length; i++) {

                var cells = rows[i].querySelectorAll('td');

                if (cells.length < 5)
                    continue;

                var id = cells[0].textContent.toLowerCase();

                var title = cells[1].textContent.toLowerCase();

                var description =
                    cells[2].textContent.toLowerCase();

                var show =
                    !query ||
                    id.indexOf(query) !== -1 ||
                    title.indexOf(query) !== -1 ||
                    description.indexOf(query) !== -1;

                rows[i].style.display = show ? '' : 'none';

                if (show)
                    visible++;
            }

            if (empty) {
                empty.style.display =
                    visible === 0 && query
                        ? 'block'
                        : 'none';
            }
        }

    </script>





    <script type="text/javascript">
        /* Clickable modules: preserve ASP.NET postback and existing server handlers. */
        (function () {
            function initSplitWorkspace() {
                var workspace = document.getElementById('<%= pnlCourseWorkspace.ClientID %>');
          if (!workspace || !workspace.parentNode || document.querySelector('.cm-b-workspace')) return;
          var modules = document.getElementById('<%= pnlModules.ClientID %>');
          var lessons = document.getElementById('<%= pnlLessons.ClientID %>');
          var assignments = document.getElementById('<%= pnlAssignments.ClientID %>');
          var submissions = document.getElementById('<%= pnlAssignmentSubmissions.ClientID %>');
          var moduleId = document.getElementById('<%= hfModuleID.ClientID %>');
          var courseId = document.getElementById('<%= hfCourseID.ClientID %>');
        var assignmentEdit=document.getElementById('<%= hfEditAssignmentID.ClientID %>');
        var key='minilms-option-b-'+(courseId?courseId.value:'course');
        function get(k){try{return sessionStorage.getItem(k)||''}catch(e){return ''}}
        function put(k,v){try{sessionStorage.setItem(k,v)}catch(e){}}
        var chosen=!!(moduleId&&moduleId.value&&moduleId.value!=='0');
        var selected=get(key)||'modules';
        if(selected==='lessons')selected='modules';
        if(assignmentEdit&&assignmentEdit.value)selected='assignments';
        if(['modules','assignments','submissions'].indexOf(selected)<0)selected='modules';
        var shell=document.createElement('div');shell.className='cm-b-workspace';
        var top=document.createElement('div');top.className='cm-b-top';
        var tabs=document.createElement('nav');tabs.className='cm-b-tabs';tabs.setAttribute('aria-label','Course workspace');
        var cols=document.createElement('div');cols.className='cm-b-columns';
        var left=document.createElement('aside');left.className='cm-b-left';
        var right=document.createElement('section');right.className='cm-b-right';
        var empty=document.createElement('div');empty.className='cm-b-empty';
        var tabButtons={};
        [['modules','Modules'],['assignments','Assignments'],['submissions','Submissions & Grading']].forEach(function(item){
          var b=document.createElement('button');b.type='button';b.className='cm-b-tab';b.textContent=item[1];
          b.addEventListener('click',function(){show(item[0])});tabs.appendChild(b);tabButtons[item[0]]=b;
        });
        workspace.parentNode.insertBefore(shell,workspace);top.appendChild(workspace);shell.appendChild(top);shell.appendChild(tabs);
        cols.appendChild(left);cols.appendChild(right);shell.appendChild(cols);
        if(modules){left.appendChild(modules);modules.style.display='block';}
        if(lessons)right.appendChild(lessons);
        if(assignments)right.appendChild(assignments);
        right.appendChild(empty);
        if(modules){var hint=document.createElement('p');hint.className='cm-b-hint';hint.textContent='Click a module card to view its lessons.';var header=modules.querySelector('.card-header');if(header)header.insertAdjacentElement('afterend',hint);}
        var grid=document.getElementById('<%= gvModules.ClientID %>');
        if(grid){
          var rows=Array.prototype.filter.call(grid.querySelectorAll('tr'),function(row){return row.querySelectorAll('td').length>=3});
          rows.forEach(function(row,index){
            var select=null;Array.prototype.forEach.call(row.querySelectorAll('input,button'),function(b){if((b.value||b.textContent||'').trim().toLowerCase()==='lessons')select=b});
            if(!select)return;
            row.setAttribute('role','button');row.tabIndex=0;
            row.setAttribute('aria-label','Open lessons for '+(row.cells[0]?row.cells[0].textContent.trim():'module'));
            if(chosen&&get(key+'-module')===String(index)){row.classList.add('cm-b-selected');row.setAttribute('aria-current','true')}
            function activate(){put(key,'modules');put(key+'-module',String(index));try{sessionStorage.removeItem('cm-open-editor')}catch(e){}select.click()}
            row.addEventListener('click',function(e){if(e.target.closest('input,button,a,select,textarea'))return;activate()});
            row.addEventListener('keydown',function(e){if(e.target===row&&(e.key==='Enter'||e.key===' ')){e.preventDefault();activate()}});
            select.addEventListener('click',function(){put(key,'modules');put(key+'-module',String(index))},true);
          });
        }
        function show(name){
          selected=name;put(key,name);
          Object.keys(tabButtons).forEach(function(k){tabButtons[k].setAttribute('aria-selected',String(k===name))});
          if(lessons)lessons.style.display='none';if(assignments)assignments.style.display='none';empty.style.display='none';
          if(!chosen){empty.style.display='block';empty.innerHTML='<strong>Select a module</strong>Click a module card on the left to display its lessons and assignments.';return}
          if(name==='modules'){
            if(lessons)lessons.style.display='block';else{empty.style.display='block';empty.innerHTML='<strong>Lessons unavailable</strong>Choose a module on the left.'}
            return;
          }
          if(!assignments){empty.style.display='block';empty.innerHTML='<strong>Assignments unavailable</strong>Choose a module on the left.';return}
          assignments.style.display='block';
          var form=assignments.querySelector('.assignment-entry');
          var list=assignments.querySelector('.assignment-list');
          var header=assignments.querySelector('.card-header');
          if(form)form.style.display=name==='assignments'?'':'none';
          if(list)list.style.display=name==='assignments'?'':'none';
          if(header)header.style.display=name==='assignments'?'':'none';
          if(submissions)submissions.style.display=name==='submissions'?'block':'none';
          if(name==='submissions'&&!submissions){empty.style.display='block';empty.innerHTML='<strong>Select an assignment</strong>'}
        }
        document.addEventListener('click',function(e){
          var t=e.target;if(!t||!t.closest)return;var v=(t.value||t.textContent||'').trim().toLowerCase();var next=null;
          if(t.closest('#<%= gvLessons.ClientID %>'))next='modules';
          if(t.closest('#<%= gvAssignments.ClientID %>'))next=v==='submissions'?'submissions':'assignments';
          if(t.closest('#<%= gvAssignmentSubmissions.ClientID %>'))next='submissions';
          if(t.id==='<%= btnSaveAssignment.ClientID %>'||t.id==='<%= btnCancelAssignment.ClientID %>')next='assignments';
          if(t.id==='<%= btnSaveSubmissionGrade.ClientID %>'||t.id==='<%= btnCancelSubmissionGrade.ClientID %>'||t.id==='<%= btnCloseAssignmentSubmissions.ClientID %>')next='submissions';
          if(next)put(key,next);
        },true);
        show(selected);
      }
      if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',initSplitWorkspace);else initSplitWorkspace();
    })();
    </script>

    <script type="text/javascript">
        /* The original ASP.NET forms are moved, not cloned: IDs and postback handlers stay intact. */
        (function () {
            function init() {
                var configs = [
                    { type: 'module', panel:'<%= pnlModules.ClientID %>', form: '.module-entry-form', edit:'<%= hfEditModuleID.ClientID %>', grid:'<%= gvModules.ClientID %>', title: 'Module', save:'<%= btnAddModule.ClientID %>', cancel:'<%= btnCancelModuleEdit.ClientID %>' },
                    { type: 'lesson', panel:'<%= pnlLessons.ClientID %>', form: '.lesson-entry-form', edit:'<%= hfEditLessonID.ClientID %>', grid:'<%= gvLessons.ClientID %>', title: 'Lesson', save:'<%= btnAddLesson.ClientID %>', cancel:'<%= btnCancelLessonEdit.ClientID %>' }
                ];
                var current = null, overlays = {};
                // Assignment actions must never reopen a previously edited lesson.
                document.addEventListener('click', function (e) {
                    var target = e.target;
                    if (target && target.closest && (target.closest('#<%= gvAssignments.ClientID %>') || target.closest('#<%= gvAssignmentSubmissions.ClientID %>'))) {
             try { sessionStorage.removeItem('cm-open-editor') } catch (ignore) { }
             close();
         }
     }, true);
                function close() { if (current) { current.classList.remove('is-open'); current = null; document.body.classList.remove('cm-modal-open') } }
                function open(c, editing) {
                    close(); var overlay = overlays[c.type]; if (!overlay) return;
                    overlay.querySelector('h3').textContent = (editing ? 'Edit ' : 'Add ') + c.title;
                    overlay.classList.add('is-open'); current = overlay; document.body.classList.add('cm-modal-open');
                    var first = overlay.querySelector('input[type=text],input:not([type]),textarea'); if (first) first.focus();
                }
                configs.forEach(function (c) {
                    var panel = document.getElementById(c.panel); if (!panel) return;
                    var form = panel.querySelector(c.form), header = panel.querySelector('.card-header'); if (!form || !header) return;
                    var launch = document.createElement('button'); launch.type = 'button'; launch.className = 'cm-editor-launch'; launch.textContent = '+ Add ' + c.title;
                    header.appendChild(launch);
                    var overlay = document.createElement('div'); overlay.className = 'cm-editor-backdrop'; overlay.setAttribute('role', 'presentation');
                    var dialog = document.createElement('div'); dialog.className = 'cm-editor-dialog ' + c.type; dialog.setAttribute('role', 'dialog'); dialog.setAttribute('aria-modal', 'true'); dialog.setAttribute('aria-label', c.title + ' editor');
                    var heading = document.createElement('div'); heading.className = 'cm-editor-dialog-head';
                    heading.innerHTML = '<div><h3>Add ' + c.title + '</h3><p>Fill in the details, then save.</p></div>';
                    var x = document.createElement('button'); x.type = 'button'; x.className = 'cm-editor-close'; x.setAttribute('aria-label', 'Close dialog'); x.textContent = '×'; heading.appendChild(x);
                    dialog.appendChild(heading); dialog.appendChild(form); overlay.appendChild(dialog);
                    document.getElementById('<%= hfCourseID.ClientID %>').parentNode.appendChild(overlay);
         overlays[c.type] = overlay;
         launch.addEventListener('click', function () { try { sessionStorage.removeItem('cm-open-editor') } catch (ignore) { } open(c, false) });
         x.addEventListener('click', function () { close() });
         overlay.addEventListener('click', function (e) { if (e.target === overlay) close() });
         var grid = document.getElementById(c.grid);
         if (grid) grid.addEventListener('click', function (e) {
             var el = e.target; if (!el) return; var value = (el.value || el.textContent || '').trim().toLowerCase();
             if (value === 'edit') { try { sessionStorage.setItem('cm-open-editor', c.type) } catch (ignore) { } }
             else { try { sessionStorage.removeItem('cm-open-editor') } catch (ignore) { } close(); }
         }, true);
         var save = document.getElementById(c.save), cancel = document.getElementById(c.cancel);
         if (save) save.addEventListener('click', function () { try { sessionStorage.setItem('cm-open-editor', c.type) } catch (ignore) { } }, true);
         if (cancel) cancel.addEventListener('click', function () { try { sessionStorage.removeItem('cm-open-editor') } catch (ignore) { } }, true);
     });
                // Navigation and unrelated postbacks must never launch a creation dialog.
                document.addEventListener('click', function (e) {
                    var t = e.target; if (!t || !t.closest) return;
                    var grid = t.closest('#<%= gvModules.ClientID %>,#<%= gvLessons.ClientID %>,#<%= gvAssignments.ClientID %>,#<%= gvAssignmentSubmissions.ClientID %>');
         if (!grid) return;
         var value = (t.value || t.textContent || '').trim().toLowerCase();
         if (value !== 'edit') { try { sessionStorage.removeItem('cm-open-editor') } catch (ignore) { } close(); }
     }, true);
                document.addEventListener('keydown', function (e) { if (e.key === 'Escape') close() });
                var pending = ''; try { pending = sessionStorage.getItem('cm-open-editor') || ''; sessionStorage.removeItem('cm-open-editor') } catch (ignore) { }
                var message = document.getElementById('<%= lblMessage.ClientID %>');
                var success = message && /successfully|updated\.|created\.|added\./i.test(message.textContent || '');
                configs.forEach(function (c) {
                    var edit = document.getElementById(c.edit);
                    // Only reopen the editor that initiated this postback. A hidden edit ID
                    // alone can be stale when an unrelated assignment action posts back.
                    var assignmentEdit = document.getElementById('<%= hfEditAssignmentID.ClientID %>');
                    if (pending === c.type && (edit && edit.value || !success) && !(assignmentEdit && assignmentEdit.value)) {
                        open(c, !!(edit && edit.value));
                    }
                });
            }
            if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init); else init();
        })();
</script>
</asp:Content>
