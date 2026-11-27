<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="model.Question"%>
<%@ page import="model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null){
    response.sendRedirect("login.jsp");
    return;
}

List<Question> questions=(List<Question>)request.getAttribute("questions");
String subject=(String)request.getAttribute("subject");

if(questions==null || questions.isEmpty()){
    response.sendRedirect("dashboard.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width,initial-scale=1.0">

<title><%=subject%> Quiz | QuizMaster Pro</title>

<link rel="stylesheet"
href="css/style.css">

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

<div class="glass-card quiz-card">

<div class="quiz-header">

<div>

<h2><%=subject%> Quiz</h2>

<p>

Total Questions :
<b><%=questions.size()%></b>

</p>

</div>

<div class="timer-box">

⏱ Time :

<span id="timerBox">

00:00

</span>

</div>

</div>

<div class="alert alert-info">

Choose the correct answer.
Use Previous and Next buttons to navigate.

</div>

<div class="progress-bar-outer">

<div
id="progressBarInner"
class="progress-bar-inner">

</div>

</div>

<div class="question-dots">

<%
for(int i=0;i<questions.size();i++){
%>

<button
type="button"
class="dot"
data-index="<%=i%>">

<%=i+1%>

</button>

<%
}
%>

</div>

<form
id="quizForm"
action="submitQuiz"
method="post">

<input
type="hidden"
name="timeTaken"
id="timeTaken">

<input
type="hidden"
name="totalTime"
id="totalTime">

<%
for(int i=0;i<questions.size();i++){

Question q=questions.get(i);
%>

<div class="question-block <%=i==0?"active":""%>">

<h3>

Question

<%=i+1%>

of

<%=questions.size()%>

</h3>

<div class="question-text">

<%=q.getQuestion()%>

</div>

<div class="option-list">

<label class="option-item">

<input
type="radio"
name="q_<%=q.getQuestionId()%>"
value="1">

<span><%=q.getOption1()%></span>

</label>

<label class="option-item">

<input
type="radio"
name="q_<%=q.getQuestionId()%>"
value="2">

<span><%=q.getOption2()%></span>

</label>

<label class="option-item">

<input
type="radio"
name="q_<%=q.getQuestionId()%>"
value="3">

<span><%=q.getOption3()%></span>

</label>

<label class="option-item">

<input
type="radio"
name="q_<%=q.getQuestionId()%>"
value="4">

<span><%=q.getOption4()%></span>

</label>

</div>

</div>

<%
}
%>

<div class="quiz-nav-buttons">

<button
type="button"
id="prevBtn"
class="btn">

⬅ Previous

</button>

<button
type="button"
id="nextBtn"
class="btn">

Next ➜

</button>

<button
type="submit"
id="submitBtn"
class="btn btn-danger"
onclick="return confirmSubmit();">

✅ Submit Quiz

</button>

</div>

</form>

</div>

</div>

<script src="<%=request.getContextPath()%>/js/quiz.js"></script>

<script>

function confirmSubmit(){

let total=document.querySelectorAll(".question-block").length;

let answered=document.querySelectorAll("input[type='radio']:checked").length;

let skipped=total-answered;

return confirm(

"Quiz Summary\n\n"+
"Subject : <%=subject%>\n"+
"Total Questions : "+total+
"\nAnswered : "+answered+
"\nSkipped : "+skipped+
"\n\nDo you want to submit the quiz?"

);

}

</script>

</body>

</html>