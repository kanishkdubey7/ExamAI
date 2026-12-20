
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Exams.aspx.cs" Inherits="ExamAI2.Student.Exams" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Available Exams | ExamAI</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #0b1020;
            color: white;
            min-height: 100vh;
            padding: 35px;
            transition: background 0.3s, color 0.3s;
        }

        .container {
            max-width: 1150px;
            margin: auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            gap: 15px;
            flex-wrap: wrap;
        }

        .header h1 {
            font-size: 30px;
        }

        .header p {
            color: #9ca3af;
            margin-top: 8px;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .back {
            color: #7dd3fc;
            background: #182b40;
            padding: 12px 18px;
            border-radius: 10px;
            text-decoration: none;
            transition: 0.3s;
        }

        .back:hover {
            background: #0c4a6e;
            color: white;
        }

        .theme-toggle {
            border: 1px solid rgba(255,255,255,0.15);
            background: #18223b;
            color: white;
            padding: 12px 16px;
            border-radius: 10px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            transition: 0.3s;
        }

        .theme-toggle:hover {
            transform: translateY(-2px);
        }

        .welcome {
            background: linear-gradient(120deg, #0ea5e9, #0284c7, #0369a1);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            animation: appear .7s ease;
        }

        .welcome h2 {
            font-size: 24px;
            margin-bottom: 10px;
            color: #ffffff;
        }

        .welcome p {
            color: #f0f9ff;
        }

        .section-title {
            margin-bottom: 20px;
            font-size: 21px;
        }

        .exam-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
            gap: 22px;
        }

        .exam-card {
            background: #151f35;
            border: 1px solid rgba(255,255,255,0.07);
            border-radius: 18px;
            padding: 25px;
            transition: .3s;
            animation: appear .6s ease;
        }

        .exam-card:hover {
            transform: translateY(-6px);
            border-color: #0ea5e9;
            box-shadow: 0 12px 30px #0005;
        }

        .subject {
            color: #38bdf8;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 13px;
        }

        .exam-card h3 {
            font-size: 20px;
            margin-bottom: 18px;
        }

        .details {
            display: flex;
            gap: 20px;
            color: #9ca3af;
            font-size: 13px;
            margin-bottom: 23px;
            flex-wrap: wrap;
        }

        .start-btn {
            display: block;
            text-align: center;
            background: linear-gradient(135deg, #0ea5e9, #0284c7);
            color: white;
            padding: 12px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: .2s;
        }

        .start-btn:hover {
            opacity: .85;
            box-shadow: 0 5px 20px rgba(14,165,233,0.3);
        }

        .empty {
            background: #151f35;
            border: 1px solid rgba(255,255,255,0.07);
            border-radius: 16px;
            padding: 35px;
            text-align: center;
            color: #9ca3af;
        }

        /* Light Mode */
        html[data-theme="light"] body {
            background: var(--bg);
            color: var(--text);
        }

        html[data-theme="light"] .header h1,
        html[data-theme="light"] .section-title,
        html[data-theme="light"] .exam-card h3,
        html[data-theme="light"] .empty h3 {
            color: var(--text);
        }

        html[data-theme="light"] .header p,
        html[data-theme="light"] .details {
            color: var(--muted);
        }

        html[data-theme="light"] .exam-card,
        html[data-theme="light"] .empty {
            background: var(--card);
            color: var(--text);
            border-color: var(--border);
        }

        html[data-theme="light"] .subject {
            color: #0284c7;
        }

        html[data-theme="light"] .back {
            background: #e0f2fe;
            color: #0369a1;
        }

        html[data-theme="light"] .theme-toggle {
            background: #ffffff;
            color: #172033;
            border-color: var(--border);
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: translateY(15px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media(max-width: 650px) {
            body {
                padding: 18px;
            }

            .header {
                flex-direction: column;
                align-items: flex-start;
                gap: 18px;
            }

            .header-right {
                width: 100%;
            }
        }
    </style>

    <!-- Global Theme CSS -->
    <link href="../Content/theme.css" rel="stylesheet" />

</head>

<body>
<form id="form1" runat="server">

    <div class="container">

        <div class="header">
            <div>
                <h1>Available Examinations</h1>
                <p>Explore and attempt your examinations.</p>
            </div>

            <div class="header-right">

                <button type="button"
                    id="themeToggle"
                    class="theme-toggle"
                    onclick="toggleExamAITheme()">
                    ☀️ Light Mode
                </button>

                <a href="Dashboard.aspx" class="back">
                    ← Dashboard
                </a>

            </div>
        </div>

        <div class="welcome">
            <h2>Ready to Test Your Knowledge?</h2>
            <p>Choose an examination below and challenge yourself.</p>
        </div>

        <h2 class="section-title">Active Examinations</h2>

        <div class="exam-grid">

            <asp:Repeater ID="rptExams" runat="server">
                <ItemTemplate>

                    <div class="exam-card">

                        <div class="subject">
                            <%#: Eval("SubjectName") %>
                        </div>

                        <h3><%#: Eval("ExamTitle") %></h3>

                        <div class="details">
                            <span>⏱ <%#: Eval("DurationMinutes") %> Minutes</span>
                            <span>📝 <%#: Eval("TotalQuestions") %> Questions</span>
                        </div>

                        <asp:HyperLink ID="lnkStart" runat="server"
                            CssClass="start-btn"
                            NavigateUrl='<%# "~/Student/StartExam.aspx?examId=" + Eval("ExamId") %>'
                            Text="Start Examination">
                        </asp:HyperLink>

                    </div>

                </ItemTemplate>
            </asp:Repeater>

        </div>

        <asp:Panel ID="pnlNoExams" runat="server"
            CssClass="empty" Visible="false">

            <h3>No Active Examinations</h3>
            <p style="margin-top:10px;">
                There are currently no examinations available. Please check again later.
            </p>

        </asp:Panel>

    </div>

</form>

<!-- Global Theme JavaScript -->
<script src="../Scripts/theme.js"></script>

</body>
</html>
