
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ResetAdmin.aspx.cs" Inherits="ExamAI2.Admin.ResetAdmin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reset Admin Password | ExamAI</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="../Content/theme.css" rel="stylesheet" />

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
            font-family: 'Segoe UI', sans-serif;
            background:
                radial-gradient(circle at top left, rgba(14,165,233,0.18), transparent 35%),
                radial-gradient(circle at bottom right, rgba(2,132,199,0.18), transparent 35%),
                var(--bg);
            color: var(--text);
            transition: background 0.3s, color 0.3s;
        }

        .theme-toggle {
            position: fixed;
            top: 22px;
            right: 25px;
            padding: 10px 16px;
            background: var(--card);
            color: var(--text);
            border: 1px solid var(--border);
            border-radius: 25px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 4px 15px rgba(0,0,0,0.12);
        }

        .card {
            width: 100%;
            max-width: 390px;
            padding: 38px;
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }

        .logo {
            width: 55px;
            height: 55px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 22px;
            border-radius: 15px;
            background: linear-gradient(135deg, #38bdf8, #0284c7);
            color: white;
            font-size: 25px;
            font-weight: 800;
        }

        h2 {
            margin: 0 0 10px;
            color: var(--text);
            font-size: 25px;
        }

        .description {
            margin: 0 0 25px;
            color: var(--muted);
            font-size: 14px;
            line-height: 1.6;
        }

        .account {
            padding: 12px 14px;
            margin-bottom: 20px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 9px;
            color: var(--text-secondary);
            font-size: 13px;
        }

        .account strong {
            color: #0ea5e9;
        }

        input[type=password] {
            display: block;
            width: 100%;
            padding: 14px;
            margin: 13px 0;
            background: var(--surface);
            color: var(--text);
            border: 1px solid var(--border);
            border-radius: 9px;
            outline: none;
            font-size: 14px;
            transition: border 0.2s, box-shadow 0.2s;
        }

        input[type=password]:focus {
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14,165,233,0.13);
        }

        input::placeholder {
            color: var(--muted);
        }

        .btn {
            width: 100%;
            padding: 14px;
            margin-top: 10px;
            background: linear-gradient(135deg, #0ea5e9, #0284c7);
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(14,165,233,0.3);
        }

        .message {
            display: block;
            margin-top: 18px;
            text-align: center;
            font-size: 13px;
            line-height: 1.5;
        }

        @media (max-width: 480px) {
            .card {
                padding: 28px 22px;
            }

            .theme-toggle {
                top: 15px;
                right: 15px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <button type="button"
            id="themeToggle"
            class="theme-toggle"
            onclick="toggleExamAITheme()">
            ☀️ Light Mode
        </button>

        <div class="card">

            <div class="logo">E</div>

            <h2>Reset Admin Password</h2>

            <p class="description">
                Create a new password for your ExamAI administrator account.
            </p>

            <div class="account">
                Account: <strong>admin@examai.com</strong>
            </div>

            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"
                placeholder="New password">
            </asp:TextBox>

            <asp:TextBox ID="txtConfirmPassword" runat="server"
                TextMode="Password"
                placeholder="Confirm new password">
            </asp:TextBox>

            <asp:Button ID="btnReset" runat="server"
                Text="Reset Password"
                CssClass="btn"
                OnClick="btnReset_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message">
            </asp:Label>

        </div>

    </form>

    <script src="../Scripts/theme.js"></script>
</body>
</html>
