
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Subjects.aspx.cs" Inherits="ExamAI2.Admin.Subjects" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Subjects | ExamAI</title>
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
            transition: background 0.3s, color 0.3s;
        }

        .container {
            max-width: 1100px;
            margin: auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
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
            gap: 12px;
        }

        .back {
            color: #38bdf8;
            text-decoration: none;
            background: var(--surface);
            border: 1px solid var(--border);
            padding: 12px 18px;
            border-radius: 10px;
            font-weight: 600;
            transition: 0.2s;
        }

        .back:hover {
            background: #0ea5e9;
            color: white;
        }

        .theme-toggle {
            padding: 11px 15px;
            background: var(--card);
            color: var(--text);
            border: 1px solid var(--border);
            border-radius: 25px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            white-space: nowrap;
        }

        .card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 28px;
            margin-bottom: 25px;
            box-shadow: 0 10px 35px rgba(0,0,0,.12);
            transition: background 0.3s, border 0.3s;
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
            font-size: 14px;
        }

        .field input,
        .field textarea {
            width: 100%;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 13px;
            color: var(--text);
            font-size: 14px;
            outline: none;
            transition: border 0.2s, box-shadow 0.2s;
        }

        .field input:focus,
        .field textarea:focus {
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14,165,233,0.12);
        }

        .field textarea {
            min-height: 85px;
            resize: vertical;
        }

        .field input::placeholder,
        .field textarea::placeholder {
            color: var(--muted);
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
            transition: 0.2s;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 18px rgba(14,165,233,0.25);
        }

        .message {
            display: block;
            margin-top: 15px;
            font-size: 14px;
            color: var(--text-secondary);
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        .subjects-grid {
            width: 100%;
            min-width: 550px;
            border-collapse: collapse;
            border-spacing: 0;
        }

        .subjects-grid th,
        .subjects-grid td {
            padding: 16px;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        .subjects-grid th {
            background: var(--surface);
            color: #0ea5e9;
            font-size: 13px;
            text-transform: uppercase;
        }

        .subjects-grid td {
            background: var(--card);
            color: var(--text-secondary);
            font-size: 14px;
        }

        .subjects-grid tr:hover td {
            background: var(--surface);
        }

        .delete-btn {
            display: inline-block;
            color: #fca5a5;
            background: rgba(220,38,38,0.15);
            border: 1px solid rgba(220,38,38,0.2);
            border-radius: 7px;
            padding: 8px 13px;
            text-decoration: none;
            cursor: pointer;
            font-size: 13px;
        }

        .delete-btn:hover {
            background: #dc2626;
            color: white;
        }

        @media(max-width: 600px) {
            body {
                padding: 18px;
            }

            .header {
                align-items: flex-start;
                flex-direction: column;
            }

            .header-right {
                width: 100%;
                flex-wrap: wrap;
            }

            .card {
                padding: 20px;
            }

            .header h1 {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="container">

        <div class="header">

            <div>
                <h1>Subject Management</h1>
                <p>Add and manage examination subjects.</p>
            </div>

            <div class="header-right">

                <button type="button"
                    id="themeToggle"
                    class="theme-toggle"
                    onclick="toggleExamAITheme()">
                    ☀️ Light Mode
                </button>

                <a href="Dashboard.aspx" class="back">← Dashboard</a>

            </div>

        </div>

        <div class="card">

            <h2>＋ Add New Subject</h2>

            <div class="field">
                <label>Subject Name</label>

                <asp:TextBox ID="txtSubjectName" runat="server"
                    placeholder="e.g. Artificial Intelligence">
                </asp:TextBox>
            </div>

            <div class="field">
                <label>Description</label>

                <asp:TextBox ID="txtDescription" runat="server"
                    TextMode="MultiLine"
                    placeholder="Enter subject description">
                </asp:TextBox>
            </div>

            <asp:Button ID="btnAddSubject" runat="server"
                Text="Add Subject"
                CssClass="btn"
                OnClick="btnAddSubject_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message">
            </asp:Label>

        </div>

        <div class="card">

            <h2>All Subjects</h2>

            <div class="table-wrapper">

                <asp:GridView ID="gvSubjects" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="SubjectId"
                    Width="100%"
                    GridLines="None"
                    CssClass="subjects-grid"
                    OnRowDeleting="gvSubjects_RowDeleting"
                    EmptyDataText="No subjects available yet.">

                    <Columns>

                        <asp:BoundField DataField="SubjectId"
                            HeaderText="ID" />

                        <asp:BoundField DataField="SubjectName"
                            HeaderText="Subject Name" />

                        <asp:BoundField DataField="Description"
                            HeaderText="Description" />

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>

                                <asp:LinkButton ID="btnDelete" runat="server"
                                    Text="Delete"
                                    CommandName="Delete"
                                    CssClass="delete-btn"
                                    OnClientClick="return confirm('Are you sure you want to delete this subject?');">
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
