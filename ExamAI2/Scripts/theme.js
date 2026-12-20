
(function () {

    // Load saved theme
    var savedTheme = localStorage.getItem("ExamAITheme") || "dark";

    document.documentElement.setAttribute("data-theme", savedTheme);

    // Switch theme
    window.toggleExamAITheme = function () {

        var currentTheme =
            document.documentElement.getAttribute("data-theme");

        var newTheme = currentTheme === "dark" ? "light" : "dark";

        document.documentElement.setAttribute("data-theme", newTheme);

        localStorage.setItem("ExamAITheme", newTheme);

        updateThemeButton();
    };

    // Update toggle button
    window.updateThemeButton = function () {

        var button = document.getElementById("themeToggle");

        if (!button) return;

        var currentTheme =
            document.documentElement.getAttribute("data-theme");

        button.innerHTML =
            currentTheme === "dark" ? "☀️ Light Mode" : "🌙 Dark Mode";
    };

    document.addEventListener("DOMContentLoaded", function () {
        updateThemeButton();
    });

})();
