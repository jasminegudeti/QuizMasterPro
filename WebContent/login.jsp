<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Login | QuizMaster Pro</title>

<link rel="stylesheet"
href="css/style.css">

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">
        Quiz<span>Master</span> Pro
    </div>

    <div class="navbar-links">

        <a href="index.jsp">Home</a>

        <a href="register.jsp">Register</a>

    </div>

</nav>

<!-- ================= LOGIN ================= -->

<div class="container">

    <div class="glass-card form-wrapper">

        <div class="login-icon">

            🔐

        </div>

        <h2>

            Welcome Back

        </h2>

        <p class="subtitle">

            Login to continue your learning journey.

        </p>

        <!-- Error Message -->

        <% if(request.getAttribute("error") != null){ %>

        <div class="alert alert-error">

            <%=request.getAttribute("error")%>

        </div>

        <% } %>

        <!-- Success Message -->

        <% if(request.getAttribute("success") != null){ %>

        <div class="alert alert-success">

            <%=request.getAttribute("success")%>

        </div>

        <% } %>

        <!-- ================= LOGIN FORM ================= -->

        <form
            id="loginForm"
            action="login"
            method="post"
            autocomplete="on">

            <!-- Email -->

            <div class="form-group">

                <label for="email">

                    Email Address

                </label>

                <input

                    type="email"

                    id="email"

                    name="email"

                    placeholder="Enter your email"

                    autocomplete="email"

                    value="<%=request.getAttribute("email")==null ? "" : request.getAttribute("email")%>"

                    required>

            </div>

            <!-- Password -->

            <div class="form-group">

                <label for="password">

                    Password

                </label>

                <input

                    type="password"

                    id="password"

                    name="password"

                    placeholder="Enter your password"

                    autocomplete="current-password"

                    required>

            </div>

            <!-- Login Button -->

            <button

                type="submit"

                id="loginBtn"

                class="btn btn-block">

                Login

            </button>

        </form>

        <!-- Footer -->

        <div class="form-footer">

            Don't have an account?

            <a href="register.jsp">

                Register Here

            </a>

        </div>

    </div>

</div>

<!-- ================= FOOTER ================= -->

<footer class="footer">

    © 2026 QuizMaster Pro |
    Learn • Practice • Improve • Succeed

</footer>

<!-- ================= JAVASCRIPT ================= -->

<script>

const form=document.getElementById("loginForm");

const btn=document.getElementById("loginBtn");

form.addEventListener("submit",function(){

    btn.disabled=true;

    btn.innerHTML="Logging In...";

});

</script>

</body>

</html>