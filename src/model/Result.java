package model;

import java.io.Serializable;

/**
 * Model class representing a row in the RESULTS table.
 */
public class Result implements Serializable {

    private static final long serialVersionUID = 1L;

    private int resultId;
    private String userEmail;
    private String subject;
    private int score;
    private int totalQuestions;
    private String dateTime;

    public Result() {
    }

    public Result(String userEmail, String subject, int score, int totalQuestions) {
        this.userEmail = userEmail;
        this.subject = subject;
        this.score = score;
        this.totalQuestions = totalQuestions;
    }

    public int getResultId() {
        return resultId;
    }

    public void setResultId(int resultId) {
        this.resultId = resultId;
    }

    public String getUserEmail() {
        return userEmail;
    }

    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }

    public int getTotalQuestions() {
        return totalQuestions;
    }

    public void setTotalQuestions(int totalQuestions) {
        this.totalQuestions = totalQuestions;
    }

    public String getDateTime() {
        return dateTime;
    }

    public void setDateTime(String dateTime) {
        this.dateTime = dateTime;
    }

    public double getPercentage() {
        if (totalQuestions == 0) return 0;
        return (score * 100.0) / totalQuestions;
    }

    public boolean isPass() {
        return getPercentage() >= 50.0;
    }
}
