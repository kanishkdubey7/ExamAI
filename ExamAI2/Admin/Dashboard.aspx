
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="ExamAI2.Admin.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ExamAI | Admin Dashboard</title>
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
            color: white;
            min-height: 100vh;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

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

        .stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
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
            font-size: 26px;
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

        .section-title {
            font-size: 21px;
            margin-bottom: 20px;
        }

        .management {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .management-card {
            background: #151f35;
            border: 1px solid rgba(255,255,255,0.07);
            border-radius: 16px;
            padding: 25px;
            transition: 0.3s;
        }

        .management-card:hover {
            transform: translateY(-5px);
            border-color: #0ea5e9;
        }

        .management-card .icon {
            font-size: 32px;
            margin-bottom: 15px;
        }

        .management-card h3 {
            margin-bottom: 10px;
        }

        .management-card p {
            color: #9ba8c5;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .manage-btn {
            display: inline-block;
            padding: 11px 20px;
            border-radius: 9px;
            background: linear-gradient(90deg, #0ea5e9, #0284c7);
            color: white;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: 0.3s;
        }

        .manage-btn:hover {
            box-shadow: 0 5px 20px rgba(14,165,233,0.35);
            transform: translateY(-2px);
        }

        /* Theme button */
        .theme-toggle {
            position: static;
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

        /* Light Mode overrides */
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
        html[data-theme="light"] .management-card {
            background: var(--card);
            color: var(--text);
            border-color: var(--border);
        }

        html[data-theme="light"] .topbar h1,
        html[data-theme="light"] .section-title,
        html[data-theme="light"] .stat-card h3,
        html[data-theme="light"] .management-card h3 {
            color: var(--text);
        }

        html[data-theme="light"] .profile,
        html[data-theme="light"] .stat-card p,
        html[data-theme="light"] .management-card p {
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

        @media(max-width: 1100px) {
            .stats {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 900px) {
            .sidebar {
                width: 190px;
            }

            .main {
                margin-left: 190px;
                width: calc(100% - 190px);
                padding: 25px;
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
            .management {
                grid-template-columns: 1fr;
            }

            .topbar {
                align-items: flex-start;
                flex-direction: column;
            }

            .topbar-right {
                width: 100%;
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

            <div class="nav-title">ADMIN MENU</div>

            <a href="Dashboard.aspx" class="nav-link active">
                ◈ Dashboard
            </a>

            <a href="Subjects.aspx" class="nav-link">
                📚 Manage Subjects
            </a>

            <a href="Exams.aspx" class="nav-link">
                📝 Manage Exams
            </a>

            <a href="Questions.aspx" class="nav-link">
                ❓ Manage Questions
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

                <h1>Admin Dashboard</h1>

                <div class="topbar-right">

                    <button type="button"
                        id="themeToggle"
                        class="theme-toggle"
                        onclick="toggleExamAITheme()">
                        ☀️ Light Mode
                    </button>

                    <div class="profile">
                        Administrator:
                        <asp:Label ID="lblAdminName" runat="server"
                            Text="Admin">
                        </asp:Label>
                    </div>

                </div>

            </div>

            <!-- Welcome -->
            <section class="welcome">

                <h2>
                    Welcome back,
                    <asp:Label ID="lblWelcomeName" runat="server"
                        Text="Admin">
                    </asp:Label>
                    👋
                </h2>

                <p>
                    Manage your examination platform from one place.
                    Monitor students, subjects, examinations and questions.
                </p>

            </section>

            <!-- Statistics -->
            <h2 class="section-title">Platform Overview</h2>

            <div class="stats">

                <div class="stat-card">
                    <div class="icon">👨‍🎓</div>
                    <h3>
                        <asp:Label ID="lblStudents" runat="server" Text="0" />
                    </h3>
                    <p>Registered Students</p>
                </div>

                <div class="stat-card">
                    <div class="icon">📚</div>
                    <h3>
                        <asp:Label ID="lblSubjects" runat="server" Text="0" />
                    </h3>
                    <p>Total Subjects</p>
                </div>

                <div class="stat-card">
                    <div class="icon">📝</div>
                    <h3>
                        <asp:Label ID="lblExams" runat="server" Text="0" />
                    </h3>
                    <p>Total Examinations</p>
                </div>

                <div class="stat-card">
                    <div class="icon">❓</div>
                    <h3>
                        <asp:Label ID="lblQuestions" runat="server" Text="0" />
                    </h3>
                    <p>Total Questions</p>
                </div>

            </div>

            <!-- Management -->
            <h2 class="section-title">System Management</h2>

            <div class="management">

                <div class="management-card">
                    <div class="icon">📚</div>
                    <h3>Subject Management</h3>
                    <p>
                        Add new subjects, update descriptions
                        and manage the available learning categories.
                    </p>
                    <a href="Subjects.aspx" class="manage-btn">
                        Manage Subjects →
                    </a>
                </div>

                <div class="management-card">
                    <div class="icon">📝</div>
                    <h3>Examination Management</h3>
                    <p>
                        Create examinations, set durations,
                        assign subjects and control exam availability.
                    </p>
                    <a href="Exams.aspx" class="manage-btn">
                        Manage Exams →
                    </a>
                </div>

                <div class="management-card">
                    <div class="icon">❓</div>
                    <h3>Question Management</h3>
                    <p>
                        Add multiple-choice questions,
                        create answer options and set correct answers.
                    </p>
                    <a href="Questions.aspx" class="manage-btn">
                        Manage Questions →
                    </a>
                </div>

                <div class="management-card">
                    <div class="icon">📊</div>
                    <h3>Student Performance</h3>
                    <p>
                        Review student attempts, examination scores
                        and overall performance.
                    </p>
                    <a href="#" class="manage-btn">
                        Coming Soon
                    </a>
                </div>

            </div>

        </main>

    </div>

</form>

<!-- Global Theme JavaScript -->
<script src="../Scripts/theme.js"></script>

</body>
</html>
