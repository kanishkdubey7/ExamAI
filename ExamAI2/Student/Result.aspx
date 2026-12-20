
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Result.aspx.cs" Inherits="ExamAI2.Student.Result" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Exam Result | ExamAI</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="../Content/theme.css" rel="stylesheet" />

    <style>
        * {
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            margin: 0;
            min-height: 100vh;
            padding: 30px 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: var(--bg);
            color: var(--text);
            transition: background 0.3s, color 0.3s;
        }

        .page {
            width: 100%;
            max-width: 720px;
        }

        .topbar {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 18px;
        }

        .theme-toggle {
            padding: 10px 16px;
            background: var(--card);
            color: var(--text);
            border: 1px solid var(--border);
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
        }

        .result-card {
            padding: 38px;
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 22px;
            box-shadow: 0 18px 50px rgba(0,0,0,0.18);
        }

        .success-icon {
            width: 72px;
            height: 72px;
            margin: 0 auto 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: rgba(14,165,233,0.15);
            color: #0ea5e9;
            font-size: 38px;
            font-weight: 700;
        }

        .heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .heading h1 {
            margin: 0 0 8px;
            color: var(--text);
            font-size: 29px;
        }

        .heading p {
            margin: 7px 0;
            color: var(--muted);
            font-size: 14px;
        }

        .student-name {
            color: #0ea5e9;
            font-weight: 700;
        }

        .exam-info {
            padding: 18px;
            margin-bottom: 22px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 13px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            padding: 10px 0;
            border-bottom: 1px solid var(--border);
            font-size: 14px;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            color: var(--muted);
        }

        .info-value {
            color: var(--text);
            font-weight: 600;
            text-align: right;
        }

        .score-panel {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 22px;
        }

        .score-box {
            padding: 22px 15px;
            text-align: center;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 14px;
        }

        .score-box.primary {
            border-color: rgba(14,165,233,0.5);
            background: rgba(14,165,233,0.08);
        }

        .score-label {
            display: block;
            margin-bottom: 9px;
            color: var(--muted);
            font-size: 13px;
        }

        .score-number {
            display: block;
            color: var(--text);
            font-size: 29px;
            font-weight: 800;
        }

        .score-box.primary .score-number {
            color: #0ea5e9;
        }

        .percentage-panel {
            padding: 20px;
            margin-bottom: 25px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 14px;
        }

        .percentage-header {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 12px;
            color: var(--text);
            font-weight: 600;
        }

        .percentage-value {
            color: #0ea5e9;
            font-size: 19px;
            font-weight: 800;
        }

        .progress-track {
            height: 11px;
            overflow: hidden;
            background: var(--border);
            border-radius: 20px;
        }

        .progress-fill {
            height: 100%;
            width: 0;
            background: linear-gradient(90deg, #38bdf8, #0284c7);
            border-radius: 20px;
        }

        .completed {
            text-align: center;
            color: var(--muted);
            font-size: 13px;
            margin-bottom: 25px;
        }

        .dashboard-btn {
            display: block;
            width: 100%;
            padding: 14px;
            text-align: center;
            text-decoration: none;
            color: white;
            background: linear-gradient(135deg, #0ea5e9, #0284c7);
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            transition: 0.2s;
        }

        .dashboard-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(14,165,233,0.25);
        }

        .error-card {
            padding: 35px;
            text-align: center;
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 18px;
        }

        .error-card h2 {
            color: var(--text);
            margin-top: 0;
        }

        .error-card p {
            color: var(--muted);
            line-height: 1.6;
        }

        @media(max-width: 520px) {
            .result-card {
                padding: 25px 18px;
            }

            .heading h1 {
                font-size: 25px;
            }

            .score-panel {
                gap: 10px;
            }

            .score-number {
                font-size: 24px;
            }

            .info-row {
                font-size: 13px;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="page">

        <div class="topbar">
            <button type="button"
                id="themeToggle"
                class="theme-toggle"
                onclick="toggleExamAITheme()">
                ☀️ Light Mode
            </button>
        </div>

        <asp:Panel ID="pnlResult" runat="server"
            Visible="false" CssClass="result-card">

            <div class="success-icon">✓</div>

            <div class="heading">
                <h1>Exam Completed!</h1>
                <p>
                    Congratulations,
                    <asp:Label ID="lblStudentName" runat="server"
                        CssClass="student-name"></asp:Label>
                </p>
                <p>Your examination result is ready.</p>
            </div>

            <div class="exam-info">

                <div class="info-row">
                    <span class="info-label">Exam</span>
                    <asp:Label ID="lblExamTitle" runat="server"
                        CssClass="info-value"></asp:Label>
                </div>

                <div class="info-row">
                    <span class="info-label">Subject</span>
                    <asp:Label ID="lblSubject" runat="server"
                        CssClass="info-value"></asp:Label>
                </div>

            </div>

            <div class="score-panel">

                <div class="score-box primary">
                    <span class="score-label">Marks Obtained</span>
                    <asp:Label ID="lblScore" runat="server"
                        CssClass="score-number"></asp:Label>
                </div>

                <div class="score-box">
                    <span class="score-label">Total Marks</span>
                    <asp:Label ID="lblTotalMarks" runat="server"
                        CssClass="score-number"></asp:Label>
                </div>

            </div>

            <div class="percentage-panel">

                <div class="percentage-header">
                    <span>Your Percentage</span>
                    <asp:Label ID="lblPercentage" runat="server"
                        CssClass="percentage-value"></asp:Label>
                </div>

                <div class="progress-track">
                    <asp:Panel ID="pnlProgressFill" runat="server"
                        CssClass="progress-fill">
                    </asp:Panel>
                </div>

            </div>

            <div class="completed">
                Submitted on:
                <asp:Label ID="lblCompletedAt" runat="server"></asp:Label>
            </div>

            <a href="Dashboard.aspx" class="dashboard-btn">
                Return to Dashboard
            </a>

        </asp:Panel>

        <asp:Panel ID="pnlError" runat="server"
            Visible="false" CssClass="error-card">

            <h2>Result Not Available</h2>

            <p>
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </p>

            <br />

            <a href="Dashboard.aspx" class="dashboard-btn">
                Return to Dashboard
            </a>

        </asp:Panel>

    </div>

</form>

<script src="../Scripts/theme.js"></script>

</body>
</html>
