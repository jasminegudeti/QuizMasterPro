<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User"%>

<%
User loggedInUser = (User) session.getAttribute("user");

if (loggedInUser == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Dashboard | QuizMaster Pro</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body class="dashboard-page">

<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">
        Quiz<span>Master</span> Pro
    </div>

    <div class="navbar-links">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="profile">Profile</a>
        <a href="logout">Logout</a>
    </div>

</nav>

<!-- ================= MAIN ================= -->

<div class="container">

    <!-- Welcome Section -->

    <div class="welcome-banner">

        <h1>
            Welcome,
            <%=loggedInUser.getName()%>! 👋
        </h1>

        <p>
            Pick a subject below and start your quiz.
        </p>

    </div>

    <!-- Error -->

    <% if(request.getAttribute("error")!=null){ %>

        <div class="alert alert-error">
            <%=request.getAttribute("error")%>
        </div>

    <% } %>

    <!-- Subject Grid -->

    <div class="subject-grid">

        <!-- HTML -->

        <div class="subject-card">

            <div class="subject-icon">🌐</div>

            <h3>HTML</h3>

            <p>Structure of the web</p>

            <a href="quiz?subject=HTML" class="btn">
                Start Quiz
            </a>

        </div>

        <!-- CSS -->

        <div class="subject-card">

            <div class="subject-icon">🎨</div>

            <h3>CSS</h3>

            <p>Style and layout</p>

            <a href="quiz?subject=CSS" class="btn">
                Start Quiz
            </a>

        </div>

        <!-- JavaScript -->

        <div class="subject-card">

            <div class="subject-icon">⚡</div>

            <h3>JavaScript</h3>

            <p>Interactivity & Logic</p>

            <a href="quiz?subject=JavaScript" class="btn">
                Start Quiz
            </a>

        </div>

        <!-- Java -->

        <div class="subject-card">

            <div class="subject-icon">☕</div>

            <h3>Java</h3>

            <p>Object-Oriented Programming</p>

            <a href="quiz?subject=Java" class="btn">
                Start Quiz
            </a>

        </div>

        <!-- SQL -->

        <div class="subject-card">

            <div class="subject-icon">🗄️</div>

            <h3>SQL</h3>

            <p>Databases & Queries</p>

            <a href="quiz?subject=SQL" class="btn">
                Start Quiz
            </a>

        </div>

        <!-- C -->

        <div class="subject-card">

            <div class="subject-icon">💻</div>

            <h3>C</h3>

            <p>Programming Fundamentals</p>

            <a href="quiz?subject=C" class="btn">
                Start Quiz
            </a>

        </div>

        <!-- DSA -->

        <div class="subject-card">

            <div class="subject-icon">🧩</div>

            <h3>DSA</h3>

            <p>Data Structures & Algorithms</p>

            <a href="quiz?subject=DSA" class="btn">
                Start Quiz
            </a>

        </div>

    </div>

</div>

<footer class="footer">

    © 2026 QuizMaster Pro | Learn • Practice • Succeed

</footer>

</body>
</html>