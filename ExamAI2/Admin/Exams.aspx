
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Exams.aspx.cs" Inherits="ExamAI2.Admin.Exams" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Exams | ExamAI</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="../Content/theme.css" rel="stylesheet" />

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
            padding: 35px;
            transition: background .3s, color .3s;
        }

        .container {
            max-width: 1100px;
            margin: auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            margin-bottom: 35px;
        }

        .header h1 {
            font-size: 30px;
            color: var(--text);
        }

        .header p {
            color: var(--muted);
            margin-top: 7px;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .theme-toggle {
            position: static;
            padding: 11px 16px;
            border: 1px solid var(--border);
            border-radius: 30px;
            background: var(--card);
            color: var(--text);
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            white-space: nowrap;
        }

        .back {
            color: #38bdf8;
            text-decoration: none;
            background: rgba(14,165,233,.13);
            padding: 12px 18px;
            border-radius: 10px;
            font-weight: 600;
            transition: .2s;
        }

        .back:hover {
            background: rgba(14,165,233,.23);
        }

        .card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 28px;
            margin-bottom: 25px;
            transition: background .3s, border .3s;
        }

        .card h2 {
            font-size: 21px;
            margin-bottom: 22px;
            color: var(--text);
        }

        .field {
            margin-bottom: 18px;
        }

        .field label {
            display: block;
            color: var(--text-secondary);
            margin-bottom: 9px;
        }

        .field input,
        .field select {
            width: 100%;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 13px;
            color: var(--text);
            font-size: 14px;
            outline: none;
            transition: .2s;
        }

        .field input:focus,
        .field select:focus {
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14,165,233,.10);
        }

        .field input::placeholder {
            color: var(--muted);
        }

        .field select option {
            background: var(--card);
            color: var(--text);
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .checkbox-field {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 15px 0 22px;
            color: var(--text-secondary);
        }

        .checkbox-field input {
            width: 17px;
            height: 17px;
            accent-color: #0ea5e9;
        }

        .checkbox-field label {
            cursor: pointer;
        }

        .btn {
            background: linear-gradient(135deg, #0ea5e9, #0284c7);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 13px 25px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: .2s;
        }

        .btn:hover {
            opacity: .88;
            transform: translateY(-2px);
            box-shadow: 0 5px 18px rgba(14,165,233,.2);
        }

        .message {
            display: block;
            margin-top: 15px;
            font-size: 14px;
            color: #38bdf8;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        .exam-grid {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
            background: var(--card);
        }

        .exam-grid th,
        .exam-grid td {
            padding: 16px;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        .exam-grid th {
            background: var(--surface);
            color: #38bdf8;
            font-size: 13px;
            text-transform: uppercase;
        }

        .exam-grid td {
            background: var(--card);
            color: var(--text-secondary);
            font-size: 14px;
        }

        .delete-btn {
            display: inline-block;
            color: #fca5a5;
            background: rgba(220,38,38,.14);
            border: 1px solid rgba(220,38,38,.2);
            border-radius: 7px;
            padding: 8px 13px;
            text-decoration: none;
            cursor: pointer;
            transition: .2s;
        }

        .delete-btn:hover {
            background: rgba(220,38,38,.25);
        }

        @media(max-width: 650px) {

            body {
                padding: 18px;
            }

            .header {
                align-items: flex-start;
                gap: 15px;
                flex-direction: column;
            }

            .header-right {
                width: 100%;
                justify-content: space-between;
            }

            .card {
                padding: 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="container">

        <div class="header">

            <div>
                <h1>Exam Management</h1>
                <p>Create and manage online examinations.</p>
            </div>

            <div class="header-right">

                <button type="button" id="themeToggle"
                    class="theme-toggle"
                    onclick="toggleExamAITheme()">
                    ☀️ Light Mode
                </button>

                <a href="Dashboard.aspx" class="back">
                    ← Dashboard
                </a>

            </div>

        </div>

        <div class="card">

            <h2>＋ Create New Exam</h2>

            <div class="field">

                <label>Select Subject</label>

                <asp:DropDownList ID="ddlSubject" runat="server">
                    <asp:ListItem Text="Select a subject" Value="" />
                </asp:DropDownList>

            </div>

            <div class="field">

                <label>Exam Title</label>

                <asp:TextBox ID="txtExamTitle" runat="server"
                    placeholder="e.g. Java Programming - Unit Test 1">
                </asp:TextBox>

            </div>

            <div class="form-grid">

                <div class="field">

                    <label>Duration (Minutes)</label>

                    <asp:TextBox ID="txtDuration" runat="server"
                        TextMode="Number"
                        placeholder="30">
                    </asp:TextBox>

                </div>

                <div class="field">

                    <label>Total Questions</label>

                    <asp:TextBox ID="txtTotalQuestions" runat="server"
                        TextMode="Number"
                        placeholder="20">
                    </asp:TextBox>

                </div>

            </div>

            <div class="checkbox-field">

                <asp:CheckBox ID="chkActive" runat="server" Checked="true" />

                <label for="chkActive">
                    Activate this exam
                </label>

            </div>

            <asp:Button ID="btnCreateExam" runat="server"
                Text="Create Exam"
                CssClass="btn"
                OnClick="btnCreateExam_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message">
            </asp:Label>

        </div>

        <div class="card">

            <h2>All Examinations</h2>

            <div class="table-wrapper">

                <asp:GridView ID="gvExams" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="ExamId"
                    Width="100%"
                    CssClass="exam-grid"
                    GridLines="None"
                    OnRowDeleting="gvExams_RowDeleting"
                    EmptyDataText="No examinations created yet.">

                    <Columns>

                        <asp:BoundField
                            DataField="ExamId"
                            HeaderText="ID" />

                        <asp:BoundField
                            DataField="ExamTitle"
                            HeaderText="Exam Title" />

                        <asp:BoundField
                            DataField="SubjectName"
                            HeaderText="Subject" />

                        <asp:BoundField
                            DataField="DurationMinutes"
                            HeaderText="Duration (Min)" />

                        <asp:BoundField
                            DataField="TotalQuestions"
                            HeaderText="Questions" />

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>

                                <asp:LinkButton ID="btnDelete" runat="server"
                                    Text="Delete"
                                    CommandName="Delete"
                                    CssClass="delete-btn"
                                    OnClientClick="return confirm('Delete this exam?');">
                                </asp:LinkButton>

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</form>

<script src="../Scripts/theme.js"></script>

</body>
</html>
