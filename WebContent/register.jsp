<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Register | QuizMaster Pro</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">
        Quiz<span>Master</span> Pro
    </div>

    <div class="navbar-links">

        <a href="index.jsp">Home</a>

        <a href="login.jsp">Login</a>

    </div>

</nav>

<!-- ================= CONTAINER ================= -->

<div class="container">

    <div class="glass-card form-wrapper">

        <h2>Create Account 🎓</h2>

        <p class="subtitle">

            Register to start your Quiz Journey

        </p>

        <!-- Error Message -->

        <% if(request.getAttribute("error") != null){ %>

            <div class="alert alert-error">

                <%= request.getAttribute("error") %>

            </div>

        <% } %>

        <!-- Success Message -->

        <% if(request.getAttribute("success") != null){ %>

            <div class="alert alert-success">

                <%= request.getAttribute("success") %>

            </div>

        <% } %>

        <!-- ================= REGISTER FORM ================= -->

        <form id="registerForm"
              action="register"
              method="post"
              autocomplete="on">

            <!-- Full Name -->

            <div class="form-group">

                <label for="name">

                    Full Name

                </label>

                <input
                    type="text"
                    id="name"
                    name="name"
                    placeholder="Enter your full name"
                    autocomplete="name"
                    value="<%= request.getAttribute("name") != null ? request.getAttribute("name") : "" %>"
                    required>

            </div>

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
                    value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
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
                    placeholder="Enter Password"
                    minlength="6"
                    required>

            </div>

            <!-- Confirm Password -->

            <div class="form-group">

                <label for="confirmPassword">

                    Confirm Password

                </label>

                <input
                    type="password"
                    id="confirmPassword"
                    name="confirmPassword"
                    placeholder="Confirm Password"
                    minlength="6"
                    required>

            </div>

            <!-- Register Button -->

            <button
                type="submit"
                class="btn btn-block"
                id="registerBtn">

                📝 Create Account

            </button>

        </form>

        <!-- Footer -->

        <div class="form-footer">

            Already have an account?

            <a href="login.jsp">

                Login Here

            </a>

        </div>

    </div>

</div>

<!-- ================= FOOTER ================= -->

<footer class="footer">

    © 2026 QuizMaster Pro | Learn • Practice • Succeed

</footer>

<!-- ================= JAVASCRIPT ================= -->

<script src="js/register.js"></script>

<script>

document.getElementById("registerForm").addEventListener("submit",function(){

    const password=document.getElementById("password").value;
    const confirm=document.getElementById("confirmPassword").value;

    if(password!==confirm){

        alert("Passwords do not match!");

        return false;

    }

    const btn=document.getElementById("registerBtn");

    btn.disabled=true;

    btn.innerHTML="Creating Account...";

});

</script>

</body>

</html>