
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Questions.aspx.cs" Inherits="ExamAI2.Admin.Questions" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Question Management | ExamAI</title>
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
        .field textarea,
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

        .field textarea {
            min-height: 100px;
            resize: vertical;
        }

        .field input::placeholder,
        .field textarea::placeholder {
            color: var(--muted);
        }

        .field input:focus,
        .field textarea:focus,
        .field select:focus {
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14,165,233,.10);
        }

        .field select option {
            background: var(--card);
            color: var(--text);
        }

        .options-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .option-title {
            color: #38bdf8;
            margin: 20px 0 15px;
            font-weight: 600;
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

        .questions-grid {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
            background: var(--card);
        }

        .questions-grid th,
        .questions-grid td {
            padding: 16px;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        .questions-grid th {
            background: var(--surface);
            color: #38bdf8;
            font-size: 13px;
            text-transform: uppercase;
        }

        .questions-grid td {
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
            cursor: pointer;
            text-decoration: none;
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

            .options-grid {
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
                <h1>Question Management</h1>
                <p>Create and manage MCQ questions for examinations.</p>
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

            <h2>＋ Add New Question</h2>

            <div class="field">

                <label>Select Subject</label>

                <asp:DropDownList ID="ddlSubject" runat="server">
                    <asp:ListItem Text="Select a subject" Value="" />
                </asp:DropDownList>

            </div>

            <div class="field">

                <label>Question</label>

                <asp:TextBox ID="txtQuestion" runat="server"
                    TextMode="MultiLine"
                    placeholder="Enter your question here...">
                </asp:TextBox>

            </div>

            <div class="option-title">
                Answer Options
            </div>

            <div class="options-grid">

                <div class="field">
                    <label>Option A</label>

                    <asp:TextBox ID="txtOptionA" runat="server"
                        placeholder="Enter option A">
                    </asp:TextBox>
                </div>

                <div class="field">
                    <label>Option B</label>

                    <asp:TextBox ID="txtOptionB" runat="server"
                        placeholder="Enter option B">
                    </asp:TextBox>
                </div>

                <div class="field">
                    <label>Option C</label>

                    <asp:TextBox ID="txtOptionC" runat="server"
                        placeholder="Enter option C">
                    </asp:TextBox>
                </div>

                <div class="field">
                    <label>Option D</label>

                    <asp:TextBox ID="txtOptionD" runat="server"
                        placeholder="Enter option D">
                    </asp:TextBox>
                </div>

            </div>

            <div class="options-grid">

                <div class="field">

                    <label>Correct Answer</label>

                    <asp:DropDownList ID="ddlCorrectAnswer" runat="server">
                        <asp:ListItem Text="Select correct answer" Value="" />
                        <asp:ListItem Text="Option A" Value="A" />
                        <asp:ListItem Text="Option B" Value="B" />
                        <asp:ListItem Text="Option C" Value="C" />
                        <asp:ListItem Text="Option D" Value="D" />
                    </asp:DropDownList>

                </div>

                <div class="field">

                    <label>Difficulty Level</label>

                    <asp:DropDownList ID="ddlDifficulty" runat="server">
                        <asp:ListItem Text="Easy" Value="Easy" />
                        <asp:ListItem Text="Medium" Value="Medium" />
                        <asp:ListItem Text="Hard" Value="Hard" />
                    </asp:DropDownList>

                </div>

            </div>

            <asp:Button ID="btnAddQuestion" runat="server"
                Text="Add Question"
                CssClass="btn"
                OnClick="btnAddQuestion_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message">
            </asp:Label>

        </div>

        <div class="card">

            <h2>All Questions</h2>

            <div class="table-wrapper">

                <asp:GridView ID="gvQuestions" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="QuestionId"
                    Width="100%"
                    CssClass="questions-grid"
                    GridLines="None"
                    OnRowDeleting="gvQuestions_RowDeleting"
                    EmptyDataText="No questions available yet.">

                    <Columns>

                        <asp:BoundField
                            DataField="QuestionId"
                            HeaderText="ID" />

                        <asp:BoundField
                            DataField="SubjectName"
                            HeaderText="Subject" />

                        <asp:BoundField
                            DataField="QuestionText"
                            HeaderText="Question" />

                        <asp:BoundField
                            DataField="Difficulty"
                            HeaderText="Difficulty" />

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>

                                <asp:LinkButton ID="btnDelete" runat="server"
                                    Text="Delete"
                                    CommandName="Delete"
                                    CssClass="delete-btn"
                                    OnClientClick="return confirm('Delete this question?');">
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
