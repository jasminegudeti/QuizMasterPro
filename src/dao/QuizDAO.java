package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import model.Question;
import model.Result;
import util.DBConnection;

/**
 * Data Access Object responsible for quiz related database operations:
 * fetching questions for a subject and persisting/retrieving quiz results.
 */
public class QuizDAO {

    /**
     * Returns up to 10 questions for the given subject, ordered randomly
     * using Oracle's DBMS_RANDOM so each attempt can vary slightly.
     */
    public List<Question> getQuestionsBySubject(String subject) {
        List<Question> questions = new ArrayList<>();
        String sql = "SELECT * FROM (SELECT QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, "
                + "CORRECT_OPTION, EXPLANATION FROM QUESTIONS WHERE SUBJECT = ? ORDER BY DBMS_RANDOM.VALUE) "
                + "WHERE ROWNUM <= 10";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, subject);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Question q = new Question();
                    q.setQuestionId(rs.getInt("QUESTION_ID"));
                    q.setSubject(rs.getString("SUBJECT"));
                    q.setQuestion(rs.getString("QUESTION"));
                    q.setOption1(rs.getString("OPTION1"));
                    q.setOption2(rs.getString("OPTION2"));
                    q.setOption3(rs.getString("OPTION3"));
                    q.setOption4(rs.getString("OPTION4"));
                    q.setCorrectOption(rs.getInt("CORRECT_OPTION"));
                    q.setExplanation(rs.getString("EXPLANATION"));
                    questions.add(q);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return questions;
    }

    /**
     * Fetches a single question by its ID (used when grading submitted answers).
     */
    public Question getQuestionById(int questionId) {
        String sql = "SELECT * FROM QUESTIONS WHERE QUESTION_ID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, questionId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Question q = new Question();
                    q.setQuestionId(rs.getInt("QUESTION_ID"));
                    q.setSubject(rs.getString("SUBJECT"));
                    q.setQuestion(rs.getString("QUESTION"));
                    q.setOption1(rs.getString("OPTION1"));
                    q.setOption2(rs.getString("OPTION2"));
                    q.setOption3(rs.getString("OPTION3"));
                    q.setOption4(rs.getString("OPTION4"));
                    q.setCorrectOption(rs.getInt("CORRECT_OPTION"));
                    q.setExplanation(rs.getString("EXPLANATION"));
                    return q;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Persists a quiz attempt result into the RESULTS table.
     */
    public boolean saveResult(Result result) {
        String sql = "INSERT INTO RESULTS (RESULT_ID, USER_EMAIL, SUBJECT, SCORE, TOTAL_QUESTIONS, DATE_TIME) "
                + "VALUES (RESULTS_SEQ.NEXTVAL, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, result.getUserEmail());
            ps.setString(2, result.getSubject());
            ps.setInt(3, result.getScore());
            ps.setInt(4, result.getTotalQuestions());
            ps.setTimestamp(5, new Timestamp(System.currentTimeMillis()));

            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Returns the total number of quizzes attempted by a user.
     */
    public int getTotalQuizzesAttempted(String email) {
        String sql = "SELECT COUNT(*) AS TOTAL FROM RESULTS WHERE USER_EMAIL = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("TOTAL");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Returns the highest percentage score achieved by a user across all attempts.
     */
    public double getHighestScorePercentage(String email) {
        String sql = "SELECT MAX((SCORE / TOTAL_QUESTIONS) * 100) AS HIGHEST FROM RESULTS WHERE USER_EMAIL = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("HIGHEST");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Returns all past results for a user, most recent first.
     */
    public List<Result> getResultsByEmail(String email) {
        List<Result> results = new ArrayList<>();
        String sql = "SELECT * FROM RESULTS WHERE USER_EMAIL = ? ORDER BY DATE_TIME DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Result r = new Result();
                    r.setResultId(rs.getInt("RESULT_ID"));
                    r.setUserEmail(rs.getString("USER_EMAIL"));
                    r.setSubject(rs.getString("SUBJECT"));
                    r.setScore(rs.getInt("SCORE"));
                    r.setTotalQuestions(rs.getInt("TOTAL_QUESTIONS"));
                    r.setDateTime(String.valueOf(rs.getTimestamp("DATE_TIME")));
                    results.add(r);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return results;
    }
}
