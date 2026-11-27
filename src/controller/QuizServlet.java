package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.QuizDAO;
import model.Question;

@WebServlet("/quiz")
public class QuizServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private QuizDAO quizDAO = new QuizDAO();


    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {


        HttpSession session = request.getSession(false);


        if(session == null || session.getAttribute("user")==null){

            response.sendRedirect("login.jsp");
            return;

        }



        String subject = request.getParameter("subject");


        if(subject==null || subject.trim().equals("")){

            response.sendRedirect("dashboard.jsp");
            return;

        }



        List<Question> questions =
                quizDAO.getQuestionsBySubject(subject);



        if(questions==null || questions.isEmpty()){


            response.sendRedirect("dashboard.jsp");
            return;

        }



        session.setAttribute(
                "quizQuestions",
                questions
        );


        session.setAttribute(
                "quizSubject",
                subject
        );



        request.setAttribute(
                "questions",
                questions
        );


        request.setAttribute(
                "subject",
                subject
        );



        RequestDispatcher rd =
                request.getRequestDispatcher("quiz.jsp");


        rd.forward(request,response);



    }



    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {


        doGet(request,response);

    }

}