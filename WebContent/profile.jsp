<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%@ page import="model.Result" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer totalAttempted = (Integer) request.getAttribute("totalAttempted");
    Double highestScore = (Double) request.getAttribute("highestScore");
    @SuppressWarnings("unchecked")
    List<Result> results = (List<Result>) request.getAttribute("results");

    if (totalAttempted == null) totalAttempted = 0;
    if (highestScore == null) highestScore = 0.0;

    String initial = loggedInUser.getName() != null && loggedInUser.getName().length() > 0
            ? loggedInUser.getName().substring(0, 1).toUpperCase() : "?";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - QuizMaster Pro</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="logo">Quiz<span>Master</span> Pro</div>
        <div class="navbar-links">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="logout">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="glass-card profile-header">
            <div class="avatar-circle"><%= initial %></div>
            <h2><%= loggedInUser.getName() %></h2>
            <p><%= loggedInUser.getEmail() %></p>
        </div>

        <div class="stats-grid">
            <div class="glass-card stat-card">
                <div class="stat-number"><%= totalAttempted %></div>
                <div>Quizzes Attempted</div>
            </div>
            <div class="glass-card stat-card">
                <div class="stat-number"><%= String.format("%.0f", highestScore) %>%</div>
                <div>Highest Score</div>
            </div>
        </div>

        <div class="glass-card">
            <h3 style="margin-bottom:16px;">Quiz History</h3>
            <% if (results == null || results.isEmpty()) { %>
                <p>You haven't attempted any quizzes yet. <a href="dashboard.jsp" style="color:#00cec9;">Start one now!</a></p>
            <% } else { %>
            <table class="history-table">
                <thead>
                    <tr>
                        <th>Subject</th>
                        <th>Score</th>
                        <th>Percentage</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Result r : results) {
                           double pct = r.getTotalQuestions() == 0 ? 0 : (r.getScore() * 100.0) / r.getTotalQuestions();
                    %>
                    <tr>
                        <td><%= r.getSubject() %></td>
                        <td><%= r.getScore() %> / <%= r.getTotalQuestions() %></td>
                        <td><%= String.format("%.0f", pct) %>%</td>
                        <td><%= r.getDateTime() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } %>
        </div>
    </div>

    <footer class="footer">&copy; 2026 QuizMaster Pro</footer>

</body>
</html>
