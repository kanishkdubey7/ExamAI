
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StartExam.aspx.cs" Inherits="ExamAI2.Student.StartExam" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Examination | ExamAI</title>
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
            padding: 30px;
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
            margin-bottom: 30px;
        }

        .header h1 {
            font-size: 27px;
            color: var(--text);
        }

        .header p {
            color: var(--muted);
            margin-top: 7px;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 15px;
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

        .timer {
            background: #082f49;
            border: 1px solid #0284c7;
            border-radius: 13px;
            padding: 13px 22px;
            text-align: center;
            min-width: 130px;
        }

        .timer small {
            display: block;
            color: #bae6fd;
            margin-bottom: 5px;
        }

        .timer strong {
            font-size: 25px;
            color: #e0f2fe;
        }

        .progress-card {
            background: var(--card);
            border: 1px solid var(--border);
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 22px;
        }

        .progress-info {
            display: flex;
            justify-content: space-between;
            color: var(--text-secondary);
            font-size: 14px;
            margin-bottom: 12px;
        }

        .progress-track {
            height: 8px;
            background: var(--surface);
            border-radius: 20px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            width: 0%;
            background: linear-gradient(90deg, #38bdf8, #0284c7);
            border-radius: 20px;
            transition: width .3s;
        }

        .question-card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 30px;
            min-height: 350px;
        }

        .question-number {
            display: inline-block;
            background: rgba(14, 165, 233, .16);
            color: #38bdf8;
            padding: 8px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 22px;
        }

        .question-text {
            display: block;
            font-size: 21px;
            line-height: 1.6;
            margin-bottom: 28px;
            color: var(--text);
        }

        /* TWO OPTIONS PER ROW */

        .options {
            width: 100%;
            border-collapse: separate;
            border-spacing: 12px;
            margin: -12px;
            margin-bottom: 0;
        }

        .options td {
            width: 50%;
            padding: 15px;
            vertical-align: middle;
            border: 1px solid var(--border);
            border-radius: 11px;
            background: var(--surface);
            transition: .2s;
        }

        .options td:hover {
            border-color: #0ea5e9;
            background: rgba(14, 165, 233, .10);
        }

        /* Keep radio button and text on the same line */

        .options input[type="radio"] {
            display: inline-block;
            vertical-align: middle;
            margin: 0 10px 0 0;
            accent-color: #0ea5e9;
            cursor: pointer;
        }

        .options label {
            display: inline;
            width: auto;
            vertical-align: middle;
            color: var(--text-secondary);
            cursor: pointer;
            padding: 0;
            border: none;
            background: transparent;
        }

        .options label:hover {
            border: none;
            background: transparent;
        }

        .navigation {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-top: 25px;
            flex-wrap: wrap;
        }

        .btn {
            border: none;
            border-radius: 10px;
            padding: 13px 24px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: .2s;
        }

        .btn:hover {
            opacity: .85;
            transform: translateY(-2px);
        }

        .previous {
            background: #334155;
            color: white;
        }

        .next {
            background: linear-gradient(135deg, #0ea5e9, #0284c7);
            color: white;
        }

        .submit {
            background: linear-gradient(135deg, #059669, #047857);
            color: white;
        }

        .message {
            display: block;
            margin-top: 18px;
            color: #f87171;
        }

        .instructions {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 15px;
            padding: 22px;
            margin-top: 25px;
        }

        .instructions h3 {
            color: #38bdf8;
            margin-bottom: 12px;
        }

        .instructions ul {
            padding-left: 20px;
            color: var(--muted);
            line-height: 2;
            font-size: 14px;
        }

        /* LIGHT MODE */

        html[data-theme="light"] .timer {
            background: #e0f2fe;
            border-color: #7dd3fc;
        }

        html[data-theme="light"] .timer small {
            color: #0369a1;
        }

        html[data-theme="light"] .timer strong {
            color: #075985;
        }

        html[data-theme="light"] .previous {
            background: #cbd5e1;
            color: #172033;
        }

        html[data-theme="light"] .options label {
            color: #334155;
        }

        html[data-theme="light"] .question-number {
            background: #e0f2fe;
            color: #0369a1;
        }

        /* MOBILE RESPONSIVENESS */

        @media(max-width: 650px) {

            body {
                padding: 16px;
            }

            .header {
                align-items: flex-start;
                flex-direction: column;
            }

            .header-right {
                width: 100%;
                justify-content: space-between;
            }

            .question-card {
                padding: 20px;
            }

            .question-text {
                font-size: 18px;
            }

            .options {
                border-spacing: 8px;
            }

            .options td {
                padding: 10px;
            }

            .options label {
                font-size: 13px;
            }

            .navigation {
                align-items: stretch;
                flex-direction: column;
            }

            .navigation .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="container">

        <div class="header">

            <div>
                <h1>Online Examination</h1>
                <p>Read each question carefully and select your answer.</p>
            </div>

            <div class="header-right">

                <button type="button" id="themeToggle"
                    class="theme-toggle"
                    onclick="toggleExamAITheme()">
                    ☀️ Light Mode
                </button>

                <div class="timer">
                    <small>TIME REMAINING</small>
                    <strong id="timerDisplay">20:00</strong>
                </div>

            </div>

        </div>

        <div class="progress-card">

            <div class="progress-info">

                <asp:Label ID="lblQuestionNumber" runat="server"
                    Text="Question 1 of 10">
                </asp:Label>

                <asp:Label ID="lblProgress" runat="server"
                    Text="0% Completed">
                </asp:Label>

            </div>

            <div class="progress-track">

                <div id="progressFill" runat="server"
                    class="progress-fill">
                </div>

            </div>

        </div>

        <div class="question-card">

            <asp:Label ID="lblExamTitle" runat="server"
                CssClass="question-number"
                Text="Examination">
            </asp:Label>

            <asp:Label ID="lblQuestionText" runat="server"
                CssClass="question-text"
                Text="Question will appear here.">
            </asp:Label>

            <asp:RadioButtonList ID="rblOptions" runat="server"
                CssClass="options"
                RepeatLayout="Table"
                RepeatColumns="2"
                RepeatDirection="Horizontal">
            </asp:RadioButtonList>

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message">
            </asp:Label>

            <div class="navigation">

                <asp:Button ID="btnPrevious" runat="server"
                    Text="← Previous"
                    CssClass="btn previous"
                    OnClick="btnPrevious_Click" />

                <asp:Button ID="btnNext" runat="server"
                    Text="Next →"
                    CssClass="btn next"
                    OnClick="btnNext_Click" />

                <asp:Button ID="btnSubmit" runat="server"
                    Text="Submit Examination"
                    CssClass="btn submit"
                    OnClick="btnSubmit_Click"
                    OnClientClick="return confirm('Are you sure you want to submit your examination?');" />

            </div>

        </div>

        <div class="instructions">

            <h3>Examination Instructions</h3>

            <ul>
                <li>Select only one answer for each question.</li>
                <li>Use Previous and Next to navigate between questions.</li>
                <li>Your answers will be saved as you navigate.</li>
                <li>Submit your examination when you have finished.</li>
                <li>The examination will be submitted automatically when the timer expires.</li>
            </ul>

        </div>

    </div>

    <asp:HiddenField ID="hfRemainingSeconds" runat="server" Value="1200" />

</form>

<script src="../Scripts/theme.js"></script>

<script type="text/javascript">

    let remainingSeconds = parseInt(
        document.getElementById('<%= hfRemainingSeconds.ClientID %>').value
    );

    let timerDisplay = document.getElementById("timerDisplay");
    let timerInterval;

    function updateTimer() {

        if (isNaN(remainingSeconds) || remainingSeconds < 0) {
            remainingSeconds = 0;
        }

        let minutes = Math.floor(remainingSeconds / 60);
        let seconds = remainingSeconds % 60;

        timerDisplay.textContent =
            String(minutes).padStart(2, '0') + ":" +
            String(seconds).padStart(2, '0');

        if (remainingSeconds <= 0) {

            clearInterval(timerInterval);

            alert("Time is up! Your examination will be submitted.");

        __doPostBack('<%= btnSubmit.UniqueID %>', '');

        return;
    }

    remainingSeconds--;
}

updateTimer();

timerInterval = setInterval(updateTimer, 1000);

</script>

</body>
</html>
