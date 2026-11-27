<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="model.User"%>
<%@ page import="model.Question"%>

<%
User loggedInUser=(User)session.getAttribute("user");

if(loggedInUser==null){
    response.sendRedirect("login.jsp");
    return;
}

List<Question> gradedQuestions=(List<Question>)request.getAttribute("gradedQuestions");

if(gradedQuestions==null){
    response.sendRedirect("dashboard.jsp");
    return;
}

String subject=(String)request.getAttribute("subject");

int total=request.getAttribute("total")==null?0:(Integer)request.getAttribute("total");
int answered=request.getAttribute("answered")==null?0:(Integer)request.getAttribute("answered");
int skipped=request.getAttribute("skipped")==null?0:(Integer)request.getAttribute("skipped");
int correct=request.getAttribute("correct")==null?0:(Integer)request.getAttribute("correct");
int wrong=request.getAttribute("wrong")==null?0:(Integer)request.getAttribute("wrong");

double percentage=request.getAttribute("percentage")==null?0:(Double)request.getAttribute("percentage");

boolean passed=request.getAttribute("passed")==null?false:(Boolean)request.getAttribute("passed");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Result | QuizMaster Pro</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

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

<div class="container">

<div class="glass-card result-summary">

<h2><%=subject%> Quiz Result</h2>

<div class="score-circle <%=passed?"":"fail"%>">

<div class="score-value">

<%=String.format("%.0f",percentage)%>%

</div>

<div class="score-label">

SCORE

</div>

</div>

<div class="result-badge <%=passed?"pass":"fail"%>">

<%=passed?"🎉 PASSED":"❌ FAILED"%>

</div>

<div class="result-stats">

<div>

<div class="stat-value"><%=total%></div>

<div class="stat-title">Total</div>

</div>

<div>

<div class="stat-value"><%=answered%></div>

<div class="stat-title">Answered</div>

</div>

<div>

<div class="stat-value"><%=skipped%></div>

<div class="stat-title">Skipped</div>

</div>

<div>

<div class="stat-value"><%=correct%></div>

<div class="stat-title">Correct</div>

</div>

<div>

<div class="stat-value"><%=wrong%></div>

<div class="stat-title">Wrong</div>

</div>

</div>

<div class="score-details">

<h3>

Score :
<%=correct%> / <%=total%>

</h3>

<h3>

Percentage :
<%=String.format("%.2f",percentage)%>%

</h3>

</div>

<div class="hero-buttons">

<a href="dashboard.jsp" class="btn">

🏠 Dashboard

</a>

<a href="quiz?subject=<%=subject%>" class="btn btn-outline">

🔄 Retry Quiz

</a>

</div>

</div>

<div class="glass-card" style="margin-top:30px;">

<h2 style="margin-bottom:25px;">

Question Review

</h2>

<%
for(int i=0;i<gradedQuestions.size();i++){

Question q=gradedQuestions.get(i);

boolean skippedAnswer=q.getSelectedOption()==0;

boolean correctAnswer=q.getSelectedOption()==q.getCorrectOption();
%>

<div class="review-item <%=correctAnswer?"":"wrong"%>">

<div class="review-question">

Q<%=i+1%>. <%=q.getQuestion()%>

</div>

<div class="review-answer">

Your Answer :

<span class="<%=correctAnswer?"correct-text":"wrong-text"%>">

<%=skippedAnswer?"Not Answered":q.getOptionText(q.getSelectedOption())%>

</span>

</div>

<%
if(!correctAnswer || skippedAnswer){
%>

<div class="review-answer">

Correct Answer :

<span class="correct-text">

<%=q.getOptionText(q.getCorrectOption())%>

</span>

</div>

<div class="review-explanation">

<b>Explanation :</b>

<br><br>

<%=q.getExplanation()%>

</div>

<%
}
%>

</div>

<%
}
%>

</div>

</div>

<footer class="footer">

© 2026 QuizMaster Pro | Learn • Practice • Succeed

</footer>

</body>

</html>