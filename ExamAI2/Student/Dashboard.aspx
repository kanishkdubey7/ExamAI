<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="ExamAI2.Student.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ExamAI | Student Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #0b1020;
            color: #fff;
            min-height: 100vh;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            background: #11182c;
            padding: 30px 20px;
            border-right: 1px solid rgba(255,255,255,0.08);
            position: fixed;
            height: 100vh;
        }

        .brand {
            font-size: 28px;
            font-weight: 800;
            text-align: center;
            margin-bottom: 45px;
            background: linear-gradient(90deg, #38bdf8, #0ea5e9);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .nav-title {
            color: #77839f;
            font-size: 11px;
            letter-spacing: 2px;
            margin: 25px 10px 15px;
        }

        .nav-link {
            display: block;
            color: #aeb9d2;
            padding: 14px 15px;
            border-radius: 10px;
            text-decoration: none;
            margin-bottom: 8px;
            transition: 0.3s;
        }

        .nav-link:hover,
        .active {
            background: linear-gradient(90deg, #0ea5e9, #0284c7);
            color: white;
            transform: translateX(4px);
        }

        /* Main Content */
        .main {
            margin-left: 250px;
            width: calc(100% - 250px);
            padding: 35px 45px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            gap: 15px;
            flex-wrap: wrap;
        }

        .topbar h1 {
            font-size: 28px;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .profile {
            background: #18223b;
            padding: 12px 20px;
            border-radius: 12px;
            color: #c5d0ea;
        }

        /* Welcome */
        .welcome {
            background: linear-gradient(115deg, #0ea5e9, #0284c7);
            padding: 35px;
            border-radius: 20px;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
            animation: appear 0.7s ease;
        }

        .welcome h2 {
            font-size: 28px;
            margin-bottom: 12px;
            color: #ffffff;
        }

        .welcome p {
            color: #f0f9ff;
            font-size: 15px;
        }

        .welcome::after {
            content: "✦";
            position: absolute;
            right: 55px;
            top: 5px;
            font-size: 120px;
            opacity: 0.15;
        }

        /* Statistics */
        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 35px;
        }

        .stat-card {
            background: #151f35;
            border: 1px solid rgba(255,255,255,0.07);
            border-radius: 16px;
            padding: 25px;
            transition: 0.3s;
            animation: appear 0.8s ease;
        }

        .stat-card:hover {
            transform: translateY(-6px);
            border-color: #0ea5e9;
        }

        .stat-card .icon {
            font-size: 25px;
            margin-bottom: 15px;
        }

        .stat-card h3 {
            font-size: 30px;
            margin-bottom: 5px;
        }

        .stat-card p {
            color: #9ba8c5;
            font-size: 14px;
        }

        /* Sections */
        .section-title {
            font-size: 21px;
            margin-bottom: 20px;
        }

        .subjects {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .subject-card {
            background: #151f35;
            border: 1px solid rgba(255,255,255,0.07);
            border-radius: 15px;
            padding: 22px;
            transition: 0.3s;
        }

        .subject-card:hover {
            transform: translateY(-5px);
            border-color: #0ea5e9;
        }

        .subject-card h3 {
            margin-bottom: 10px;
            font-size: 17px;
        }

        .subject-card p {
            color: #9ba8c5;
            font-size: 13px;
            line-height: 1.6;
        }

        .subject-icon {
            font-size: 28px;
            margin-bottom: 15px;
        }

        .empty-message {
            color: #9ba8c5;
            padding: 20px;
            background: #151f35;
            border-radius: 12px;
        }

        /* Theme Toggle */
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

        /* Light Mode */
        html[data-theme="light"] body {
            background: var(--bg);
            color: var(--text);
        }

        html[data-theme="light"] .sidebar {
            background: var(--sidebar);
            border-color: var(--border);
        }

        html[data-theme="light"] .nav-link {
            color: var(--text-secondary);
        }

        html[data-theme="light"] .nav-link:hover,
        html[data-theme="light"] .nav-link.active {
            background: linear-gradient(90deg, #0ea5e9, #0284c7);
            color: #ffffff;
        }

        html[data-theme="light"] .profile,
        html[data-theme="light"] .stat-card,
        html[data-theme="light"] .subject-card,
        html[data-theme="light"] .empty-message {
            background: var(--card);
            color: var(--text);
            border-color: var(--border);
        }

        html[data-theme="light"] .topbar h1,
        html[data-theme="light"] .section-title,
        html[data-theme="light"] .stat-card h3,
        html[data-theme="light"] .subject-card h3 {
            color: var(--text);
        }

        html[data-theme="light"] .profile,
        html[data-theme="light"] .stat-card p,
        html[data-theme="light"] .subject-card p,
        html[data-theme="light"] .empty-message {
            color: var(--muted);
        }

        html[data-theme="light"] .theme-toggle {
            background: #ffffff;
            color: #172033;
            border-color: var(--border);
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

        /* Responsive */
        @media(max-width: 900px) {
            .sidebar {
                width: 190px;
            }

            .main {
                margin-left: 190px;
                width: calc(100% - 190px);
                padding: 25px;
            }

            .stats,
            .subjects {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 600px) {
            .sidebar {
                display: none;
            }

            .main {
                margin-left: 0;
                width: 100%;
                padding: 20px;
            }

            .stats,
            .subjects {
                grid-template-columns: 1fr;
            }

            .topbar {
                align-items: flex-start;
                flex-direction: column;
            }

            .topbar-right {
                width: 100%;
            }

            .welcome {
                padding: 25px;
            }
        }
    </style>

    <!-- Global Theme CSS -->
    <link href="../Content/theme.css" rel="stylesheet" />

</head>

<body>

<form id="form1" runat="server">

    <div class="layout">

        <!-- Sidebar -->
        <aside class="sidebar">

            <div class="brand">ExamAI</div>

            <div class="nav-title">MAIN MENU</div>

            <a href="Dashboard.aspx" class="nav-link active">
                ◈ Dashboard
            </a>

            <a href="Exams.aspx" class="nav-link">
                ▣ Available Exams
            </a>

            <!-- FIXED EXAM HISTORY LINK -->
            <a href="ExamHistory.aspx" class="nav-link">
                ◷ Exam History
            </a>

            <!-- FIXED MY RESULTS LINK -->
            <a href="MyResults.aspx" class="nav-link">
                ◉ My Results
            </a>

            <div class="nav-title">ACCOUNT</div>

            <asp:HyperLink ID="lnkLogout" runat="server"
                NavigateUrl="~/Account/Login.aspx"
                CssClass="nav-link">
                ⇥ Logout
            </asp:HyperLink>

        </aside>

        <!-- Main Content -->
        <main class="main">

            <div class="topbar">

                <h1>Student Dashboard</h1>

                <div class="topbar-right">

                    <button type="button"
                        id="themeToggle"
                        class="theme-toggle"
                        onclick="toggleExamAITheme()">
                        ☀️ Light Mode
                    </button>

                    <div class="profile">
                        Welcome,
                        <asp:Label ID="lblTopName" runat="server"
                            Text="Student">
                        </asp:Label>
                    </div>

                </div>

            </div>

            <!-- Welcome Section -->
            <section class="welcome">

                <h2>
                    Hello,
                    <asp:Label ID="lblStudentName" runat="server"
                        Text="Student">
                    </asp:Label>
                    👋
                </h2>

                <p>
                    Welcome to ExamAI. Your learning journey starts here.
                    Prepare, practice and track your performance.
                </p>

            </section>

            <!-- Statistics -->
            <h2 class="section-title">Your Overview</h2>

            <div class="stats">

                <div class="stat-card">
                    <div class="icon">📚</div>
                    <h3>
                        <asp:Label ID="lblSubjects" runat="server"
                            Text="0">
                        </asp:Label>
                    </h3>
                    <p>Available Subjects</p>
                </div>

                <div class="stat-card">
                    <div class="icon">📝</div>
                    <h3>
                        <asp:Label ID="lblExams" runat="server"
                            Text="0">
                        </asp:Label>
                    </h3>
                    <p>Active Exams</p>
                </div>

                <div class="stat-card">
                    <div class="icon">🏆</div>
                    <h3>
                        <asp:Label ID="lblAttempts" runat="server"
                            Text="0">
                        </asp:Label>
                    </h3>
                    <p>Exams Attempted</p>
                </div>

            </div>

            <!-- Subjects -->
            <h2 class="section-title">Available Subjects</h2>

            <asp:Repeater ID="rptSubjects" runat="server">

                <HeaderTemplate>
                    <div class="subjects">
                </HeaderTemplate>

                <ItemTemplate>

                    <div class="subject-card">

                        <div class="subject-icon">📘</div>

                        <h3>
                            <%#: Eval("SubjectName") %>
                        </h3>

                        <p>
                            <%#: Eval("Description") %>
                        </p>

                    </div>

                </ItemTemplate>

                <FooterTemplate>
                    </div>
                </FooterTemplate>

            </asp:Repeater>

            <asp:Label ID="lblNoSubjects" runat="server"
                CssClass="empty-message"
                Visible="false"
                Text="No subjects are available right now.">
            </asp:Label>

        </main>

    </div>

</form>

<!-- Global Theme JavaScript -->
<script src="../Scripts/theme.js"></script>

</body>
</html>
