
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ExamAI2.Account.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ExamAI | Login</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="../Content/theme.css" rel="stylesheet" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #082f49, #0c2340, #0f172a);
            overflow: hidden;
            color: white;
            transition: background .3s, color .3s;
        }

        .theme-toggle {
            position: fixed;
            top: 22px;
            right: 25px;
            z-index: 10;
            padding: 11px 17px;
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 30px;
            background: rgba(255,255,255,0.1);
            color: white;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            backdrop-filter: blur(10px);
        }

        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(2px);
            opacity: 0.35;
            animation: float 8s infinite ease-in-out alternate;
        }

        .orb1 {
            width: 300px;
            height: 300px;
            background: #0ea5e9;
            top: -100px;
            left: -80px;
        }

        .orb2 {
            width: 250px;
            height: 250px;
            background: #38bdf8;
            bottom: -80px;
            right: -50px;
            animation-delay: 2s;
        }

        @keyframes float {
            from {
                transform: translateY(0px);
            }

            to {
                transform: translateY(45px);
            }
        }

        .login-card {
            width: 420px;
            max-width: 92%;
            padding: 45px 38px;
            border-radius: 22px;
            background: rgba(255,255,255,0.08);
            border: 1px solid rgba(255,255,255,0.18);
            backdrop-filter: blur(18px);
            box-shadow: 0 20px 60px rgba(0,0,0,0.4);
            animation: appear 0.8s ease;
            position: relative;
            z-index: 1;
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: translateY(35px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .logo {
            text-align: center;
            font-size: 34px;
            font-weight: 800;
            letter-spacing: 1px;
            background: linear-gradient(90deg, #7dd3fc, #0ea5e9);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .subtitle {
            text-align: center;
            color: #bae6fd;
            margin-top: 8px;
            margin-bottom: 32px;
            font-size: 14px;
        }

        .field {
            margin-bottom: 20px;
        }

        .field label {
            display: block;
            margin-bottom: 9px;
            font-size: 14px;
            color: #e0f2fe;
        }

        .field input {
            width: 100%;
            padding: 14px 16px;
            border-radius: 11px;
            border: 1px solid rgba(255,255,255,0.15);
            background: rgba(255,255,255,0.08);
            color: white;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }

        .field input:focus {
            border-color: #38bdf8;
            box-shadow: 0 0 15px rgba(56,189,248,0.25);
        }

        .field input::placeholder {
            color: #a5c5d8;
        }

        .login-btn {
            width: 100%;
            padding: 15px;
            border: none;
            border-radius: 11px;
            background: linear-gradient(90deg, #0ea5e9, #0284c7);
            color: white;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 8px;
        }

        .login-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(14,165,233,0.4);
        }

        .message {
            display: block;
            text-align: center;
            margin-top: 18px;
            font-size: 14px;
            color: #fca5a5;
        }

        .register-link {
            text-align: center;
            margin-top: 25px;
            color: #bae6fd;
            font-size: 14px;
        }

        .register-link a {
            color: #7dd3fc;
            text-decoration: none;
            font-weight: 600;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        /* LIGHT MODE */

        html[data-theme="light"] body {
            background: linear-gradient(135deg, #e0f2fe, #f0f9ff, #dbeafe);
            color: #172033;
        }

        html[data-theme="light"] .orb1 {
            background: #38bdf8;
            opacity: 0.25;
        }

        html[data-theme="light"] .orb2 {
            background: #0ea5e9;
            opacity: 0.2;
        }

        html[data-theme="light"] .login-card {
            background: rgba(255,255,255,0.85);
            border: 1px solid rgba(14,165,233,0.2);
            box-shadow: 0 20px 60px rgba(15,23,42,0.12);
        }

        html[data-theme="light"] .subtitle {
            color: #64748b;
        }

        html[data-theme="light"] .field label {
            color: #334155;
        }

        html[data-theme="light"] .field input {
            background: #f8fafc;
            border-color: #cbd5e1;
            color: #172033;
        }

        html[data-theme="light"] .field input::placeholder {
            color: #94a3b8;
        }

        html[data-theme="light"] .field input:focus {
            border-color: #0ea5e9;
            box-shadow: 0 0 15px rgba(14,165,233,0.15);
        }

        html[data-theme="light"] .register-link {
            color: #64748b;
        }

        html[data-theme="light"] .register-link a {
            color: #0284c7;
        }

        html[data-theme="light"] .theme-toggle {
            background: white;
            color: #172033;
            border-color: #cbd5e1;
        }

        @media(max-width: 500px) {
            .login-card {
                padding: 35px 25px;
            }

            .theme-toggle {
                top: 15px;
                right: 15px;
            }
        }
    </style>
</head>

<body>

    <button type="button" id="themeToggle"
        class="theme-toggle"
        onclick="toggleExamAITheme()">
        ☀️ Light Mode
    </button>

    <div class="orb orb1"></div>
    <div class="orb orb2"></div>

    <form id="form1" runat="server">

        <div class="login-card">

            <div class="logo">ExamAI</div>

            <div class="subtitle">
                Welcome back! Sign in to continue.
            </div>

            <div class="field">

                <label>Email Address</label>

                <asp:TextBox ID="txtEmail" runat="server"
                    TextMode="Email"
                    placeholder="Enter your email address">
                </asp:TextBox>

            </div>

            <div class="field">

                <label>Password</label>

                <asp:TextBox ID="txtPassword" runat="server"
                    TextMode="Password"
                    placeholder="Enter your password">
                </asp:TextBox>

            </div>

            <asp:Button ID="btnLogin" runat="server"
                Text="Sign In"
                CssClass="login-btn"
                OnClick="btnLogin_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message">
            </asp:Label>

            <div class="register-link">
                Don't have an account?
                <a href="Register.aspx">Create Account</a>
            </div>

        </div>

    </form>

    <script src="../Scripts/theme.js"></script>

</body>
</html>
