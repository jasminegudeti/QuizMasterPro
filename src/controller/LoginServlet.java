package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.LoginDAO;
import model.User;

/**
 * Authenticates users against the Oracle database and establishes
 * an HttpSession on successful login.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final LoginDAO loginDAO = new LoginDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");


        // ================= VALIDATION =================

        if (email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            request.setAttribute(
                    "error",
                    "Email and password are required."
            );

            request.getRequestDispatcher("login.jsp")
                   .forward(request, response);

            return;
        }


        // ================= CHECK USER =================

        User user = loginDAO.validateUser(
                email.trim(),
                password
        );


        // ================= LOGIN SUCCESS =================

        if (user != null) {

            HttpSession session =
                    request.getSession(true);


            // Store user information
            session.setAttribute("user", user);

            session.setAttribute(
                    "userEmail",
                    user.getEmail()
            );

            session.setAttribute(
                    "userName",
                    user.getName()
            );


            // Login success message
            session.setAttribute(
                    "loginSuccess",
                    "Login successful!"
            );


            // Session timeout: 30 minutes
            session.setMaxInactiveInterval(
                    30 * 60
            );


            // Go to dashboard
            response.sendRedirect(
                    "dashboard.jsp"
            );

        }


        // ================= LOGIN FAILED =================

        else {

            request.setAttribute(
                    "error",
                    "Invalid email or password."
            );

            request.setAttribute(
                    "email",
                    email
            );


            RequestDispatcher rd =
                    request.getRequestDispatcher(
                            "login.jsp"
                    );

            rd.forward(
                    request,
                    response
            );
        }
    }


    // ================= GET =================

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("login.jsp");
    }
}