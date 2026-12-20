
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TestConnection.aspx.cs" Inherits="ExamAI2.TestConnection" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ExamAI - Database Test</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: linear-gradient(135deg, #0f172a, #312e81);
            color: white;
            font-family: Arial, sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            background: rgba(30, 41, 59, 0.95);
            padding: 45px;
            width: 90%;
            max-width: 480px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 20px 60px rgba(0,0,0,0.35);
            animation: appear 0.8s ease;
        }

        h1 {
            color: #a5b4fc;
            font-size: 38px;
            margin-bottom: 10px;
        }

        h2 {
            font-size: 19px;
            color: #cbd5e1;
        }

        .status {
            display: block;
            margin-top: 30px;
            font-size: 18px;
            font-weight: bold;
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: translateY(25px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <h1>ExamAI</h1>

            <h2>Database Connection Test</h2>

            <asp:Label
                ID="lblStatus"
                runat="server"
                CssClass="status"
                Text="Checking connection...">
            </asp:Label>

        </div>

    </form>
</body>
</html>

