package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.QuizDAO;
import model.Question;
import model.Result;
import model.User;


@WebServlet("/submitQuiz")
public class SubmitQuizServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final QuizDAO quizDAO = new QuizDAO();



    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {



        HttpSession session = request.getSession(false);


        if(session == null || session.getAttribute("user") == null){

            response.sendRedirect("login.jsp");
            return;

        }



        List<Question> questions =
                (List<Question>) session.getAttribute("quizQuestions");


        String subject =
                (String) session.getAttribute("quizSubject");


        User user =
                (User) session.getAttribute("user");



        if(questions == null || questions.isEmpty()){

            response.sendRedirect("dashboard.jsp");
            return;

        }



        int correct = 0;

        int wrong = 0;

        int answered = 0;

        int skipped = 0;



        List<Question> gradedQuestions =
                new ArrayList<>();




        for(Question q : questions){



            String selectedStr =
                    request.getParameter(
                    "q_" + q.getQuestionId()
                    );



            int selected = 0;



            if(selectedStr != null &&
               !selectedStr.trim().isEmpty()){


                try{

                    selected =
                    Integer.parseInt(selectedStr);

                }
                catch(Exception e){

                    selected = 0;

                }

            }




            q.setSelectedOption(selected);



            if(selected == 0){

                skipped++;

            }
            else{

                answered++;


                if(selected == q.getCorrectOption()){

                    correct++;

                }
                else{

                    wrong++;

                }

            }



            gradedQuestions.add(q);

        }





        int total = questions.size();



        double percentage =
                total == 0 ?
                0 :
                (correct * 100.0) / total;



        Result result =
                new Result(
                user.getEmail(),
                subject,
                correct,
                total
                );


        quizDAO.saveResult(result);





        session.removeAttribute("quizQuestions");

        session.removeAttribute("quizSubject");





        request.setAttribute(
                "gradedQuestions",
                gradedQuestions
        );


        request.setAttribute(
                "subject",
                subject
        );


        request.setAttribute(
                "total",
                total
        );


        request.setAttribute(
                "answered",
                answered
        );


        request.setAttribute(
                "skipped",
                skipped
        );


        request.setAttribute(
                "correct",
                correct
        );


        request.setAttribute(
                "wrong",
                wrong
        );


        request.setAttribute(
                "score",
                correct
        );


        request.setAttribute(
                "percentage",
                percentage
        );


        request.setAttribute(
                "passed",
                percentage >= 50
        );




        RequestDispatcher rd =
                request.getRequestDispatcher(
                "result.jsp"
                );


        rd.forward(request,response);

    }





    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {


        response.sendRedirect("dashboard.jsp");

    }

}