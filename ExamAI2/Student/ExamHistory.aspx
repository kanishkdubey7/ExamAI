
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ExamHistory.aspx.cs" Inherits="ExamAI2.Student.ExamHistory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Exam History | ExamAI</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="<%= ResolveUrl("~/Content/theme.css") %>" rel="stylesheet" />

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
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 260px;
            min-width: 260px;
            background: var(--sidebar);
            border-right: 1px solid var(--border);
            padding: 30px 20px;
        }

        .logo {
            text-align: center;
            color: #0EA5E9;
            font-size: 32px;
            font-weight: 800;
            margin-bottom: 55px;
        }

        .menu-title {
            color: var(--muted);
            font-size: 13px;
            letter-spacing: 3px;
            margin: 25px 10px 18px;
        }

        .nav-link {
            display: block;
            text-decoration: none;
            color: var(--text-secondary);
            padding: 17px 18px;
            border-radius: 14px;
            margin-bottom: 10px;
            font-size: 16px;
            transition: 0.2s;
        }

        .nav-link:hover,
        .nav-link.active {
            color: white;
            background: linear-gradient(110deg, #0EA5E9, #0284C7);
        }

        .main {
            flex: 1;
            min-width: 0;
            padding: 35px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 35px;
        }

        .topbar h1 {
            font-size: 29px;
        }

        .subtitle {
            color: var(--muted);
            margin-top: 8px;
        }

        .theme-toggle {
            padding: 11px 16px;
            border: 1px solid var(--border);
            border-radius: 25px;
            background: var(--card);
            color: var(--text);
            font-weight: 600;
            cursor: pointer;
        }

        .welcome {
            margin-bottom: 28px;
        }

        .welcome h2 {
            font-size: 23px;
            margin-bottom: 8px;
        }

        .welcome p {
            color: var(--muted);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
            margin-bottom: 35px;
        }

        .stat-card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 25px;
        }

        .stat-icon {
            font-size: 27px;
            margin-bottom: 15px;
        }

        .stat-card h3 {
            font-size: 29px;
            color: #0EA5E9;
            margin-bottom: 7px;
        }

        .stat-card p {
            color: var(--muted);
            font-size: 14px;
        }

        .section {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 25px;
        }

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            margin-bottom: 22px;
        }

        .section-heading h2 {
            font-size: 21px;
        }

        .section-heading span {
            color: var(--muted);
            font-size: 13px;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        .history-grid {
            width: 100%;
            min-width: 850px;
            border-collapse: collapse;
        }

        .history-grid th {
            background: var(--surface);
            color: var(--text);
            text-align: left;
            padding: 15px;
            font-size: 13px;
            white-space: nowrap;
        }

        .history-grid td {
            padding: 16px 15px;
            border-bottom: 1px solid var(--border);
            color: var(--text-secondary);
            font-size: 14px;
        }

        .history-grid tr:last-child td {
            border-bottom: none;
        }

        .empty-message {
            background: var(--surface);
            padding: 35px 20px;
            text-align: center;
            border-radius: 12px;
            color: var(--muted);
        }

        .empty-message h3 {
            color: var(--text);
            margin-bottom: 10px;
        }

        .start-link {
            display: inline-block;
            margin-top: 18px;
            background: #0EA5E9;
            color: white;
            text-decoration: none;
            padding: 11px 22px;
            border-radius: 9px;
            font-weight: 600;
        }

        .start-link:hover {
            background: #0284C7;
        }

        .footer {
            text-align: center;
            color: var(--muted);
            font-size: 13px;
            margin-top: 30px;
        }

        @media(max-width: 1100px) {
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 750px) {
            .layout {
                display: block;
            }

            .sidebar {
                width: 100%;
                min-width: 0;
            }

            .main {
                padding: 22px 15px;
            }

            .section {
                padding: 16px;
            }
        }

        @media(max-width: 420px) {
            .topbar {
                align-items: flex-start;
                flex-direction: column;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="layout">

        <!-- SIDEBAR -->
        <aside class="sidebar">

            <div class="logo">ExamAI</div>

            <div class="menu-title">MAIN MENU</div>

            <a href="Dashboard.aspx" class="nav-link">◇ Dashboard</a>
            <a href="Exams.aspx" class="nav-link">▣ Available Exams</a>
            <a href="ExamHistory.aspx" class="nav-link active">◷ Exam History</a>
            <a href="MyResults.aspx" class="nav-link">◉ My Results</a>

            <div class="menu-title">ACCOUNT</div>

            <a href="../Account/Login.aspx" class="nav-link">⇥ Logout</a>

        </aside>

        <!-- MAIN CONTENT -->
        <main class="main">

            <div class="topbar">
                <div>
                    <h1>Exam History</h1>
                    <p class="subtitle">View all your previous examination attempts</p>
                </div>

                <button type="button" id="themeToggle"
                    class="theme-toggle" onclick="toggleExamAITheme()">
                    ☀️ Light Mode
                </button>
            </div>

            <!-- STUDENT WELCOME -->
            <div class="welcome">
                <h2>
                    Hello,
                    <asp:Label ID="lblStudentName" runat="server" Text="Student" />!
                </h2>

                <p>Here you can track your examination activity.</p>
            </div>

            <!-- STATISTICS -->
            <div class="stats-grid">

                <div class="stat-card">
                    <div class="stat-icon">📝</div>
                    <h3>
                        <asp:Label ID="lblTotalAttempts" runat="server" Text="0" />
                    </h3>
                    <p>Total Exam Attempts</p>
                </div>

                <div class="stat-card">
                    <div class="stat-icon">✅</div>
                    <h3>
                        <asp:Label ID="lblCompletedAttempts" runat="server" Text="0" />
                    </h3>
                    <p>Completed Exams</p>
                </div>

            </div>

            <!-- EXAM HISTORY -->
            <div class="section">

                <div class="section-heading">
                    <h2>Previous Attempts</h2>
                    <span>Your examination records</span>
                </div>

                <asp:Panel ID="pnlNoHistory" runat="server" Visible="false">

                    <div class="empty-message">
                        <h3>No Exam History</h3>

                        <p>
                            You have not attempted any examinations yet.
                            Your exam history will appear here.
                        </p>

                        <a href="Exams.aspx" class="start-link">
                            Explore Exams
                        </a>
                    </div>

                </asp:Panel>

                <asp:Panel ID="pnlHistory" runat="server" Visible="false">

                    <div class="table-container">

                        <asp:GridView ID="gvHistory" runat="server"
                            AutoGenerateColumns="False"
                            CssClass="history-grid"
                            GridLines="None"
                            Width="100%">

                            <Columns>

                                <asp:BoundField
                                    DataField="ExamTitle"
                                    HeaderText="Exam Name" />

                                <asp:BoundField
                                    DataField="SubjectName"
                                    HeaderText="Subject" />

                                <asp:BoundField
                                    DataField="Score"
                                    HeaderText="Marks Obtained" />

                                <asp:BoundField
                                    DataField="TotalMarks"
                                    HeaderText="Total Marks" />

                                <asp:BoundField
                                    DataField="Percentage"
                                    HeaderText="Percentage"
                                    DataFormatString="{0:0.00}%" />

                                <asp:BoundField
                                    DataField="StartTime"
                                    HeaderText="Attempt Date"
                                    DataFormatString="{0:dd MMM yyyy}" />

                                <asp:BoundField
                                    DataField="Status"
                                    HeaderText="Status" />

                            </Columns>

                        </asp:GridView>

                    </div>

                </asp:Panel>

            </div>

            <div class="footer">
                ExamAI - AI Based Online Examination System
            </div>

        </main>

    </div>

</form>

<script src="<%= ResolveUrl("~/Scripts/theme.js") %>"></script>

</body>
</html>
