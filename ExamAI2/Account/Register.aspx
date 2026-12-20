
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="ExamAI2.Account.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ExamAI - Student Registration</title>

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
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
            background: linear-gradient(135deg, #082f49, #0c2340, #0f172a);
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

        .register-card {
            width: 430px;
            max-width: 92%;
            padding: 40px;
            background: rgba(255,255,255,0.09);
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            animation: appear 0.7s ease;
            position: relative;
            z-index: 1;
        }

        h1 {
            text-align: center;
            font-size: 34px;
            font-weight: 800;
            letter-spacing: 1px;
            background: linear-gradient(90deg, #7dd3fc, #0ea5e9);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #bae6fd;
            margin-bottom: 28px;
        }

        .field {
            margin-bottom: 17px;
        }

        .field label {
            display: block;
            margin-bottom: 8px;
            color: #e0f2fe;
            font-size: 14px;
        }

        .field input {
            width: 100%;
            padding: 13px;
            border: 1px solid rgba(255,255,255,0.18);
            border-radius: 9px;
            background: rgba(255,255,255,0.08);
            color: white;
            outline: none;
            font-size: 14px;
            transition: .3s;
        }

        .field input:focus {
            border-color: #38bdf8;
            box-shadow: 0 0 8px rgba(56,189,248,0.3);
        }

        .field input::placeholder {
            color: #a5c5d8;
        }

        .register-btn {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(90deg, #0ea5e9, #0284c7);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: .3s;
        }

        .register-btn:hover {
            opacity: 0.9;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(14,165,233,0.3);
        }

        .message {
            display: block;
            margin-top: 18px;
            text-align: center;
            font-size: 14px;
            color: #fca5a5;
        }

        .login-link {
            text-align: center;
            margin-top: 22px;
            color: #bae6fd;
            font-size: 14px;
        }

        .login-link a {
            color: #7dd3fc;
            font-weight: 600;
            text-decoration: none;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* LIGHT MODE */

        html[data-theme="light"] body {
            background: linear-gradient(135deg, #e0f2fe, #f0f9ff, #dbeafe);
            color: #172033;
        }

        html[data-theme="light"] .register-card {
            background: rgba(255,255,255,0.88);
            border-color: rgba(14,165,233,0.2);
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
            box-shadow: 0 0 8px rgba(14,165,233,0.15);
        }

        html[data-theme="light"] .login-link {
            color: #64748b;
        }

        html[data-theme="light"] .login-link a {
            color: #0284c7;
        }

        html[data-theme="light"] .theme-toggle {
            background: white;
            color: #172033;
            border-color: #cbd5e1;
        }

        @media(max-width: 500px) {
            .register-card {
                padding: 30px 22px;
            }

            .theme-toggle {
                top: 12px;
                right: 12px;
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

    <form id="form1" runat="server">

        <div class="register-card">

            <h1>ExamAI</h1>

            <div class="subtitle">
                Create your student account
            </div>

            <div class="field">

                <label>Full Name</label>

                <asp:TextBox ID="txtName" runat="server"
                    placeholder="Enter your full name" />

            </div>

            <div class="field">

                <label>Email Address</label>

                <asp:TextBox ID="txtEmail" runat="server"
                    TextMode="Email"
                    placeholder="Enter your email" />

            </div>

            <div class="field">

                <label>Password</label>

                <asp:TextBox ID="txtPassword" runat="server"
                    TextMode="Password"
                    placeholder="Create a password" />

            </div>

            <div class="field">

                <label>Confirm Password</label>

                <asp:TextBox ID="txtConfirmPassword" runat="server"
                    TextMode="Password"
                    placeholder="Confirm your password" />

            </div>

            <asp:Button ID="btnRegister" runat="server"
                Text="Create Account"
                CssClass="register-btn"
                OnClick="btnRegister_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="message" />

            <div class="login-link">
                Already registered?
                <a href="Login.aspx">Login here</a>
            </div>

        </div>

    </form>

    <script src="../Scripts/theme.js"></script>

</body>
</html>
