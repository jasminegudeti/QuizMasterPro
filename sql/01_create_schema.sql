-- ============================================================================
-- QuizMaster Pro - Oracle Database XE Schema Creation Script
-- ============================================================================
-- Run this script while connected as the QUIZMASTER schema user
-- (see README.md for instructions on creating the user/schema first).
-- ============================================================================

-- Drop existing objects if re-running the script (ignore errors on first run)
-- DROP TABLE RESULTS CASCADE CONSTRAINTS;
-- DROP TABLE QUESTIONS CASCADE CONSTRAINTS;
-- DROP TABLE USERS CASCADE CONSTRAINTS;
-- DROP SEQUENCE USERS_SEQ;
-- DROP SEQUENCE QUESTIONS_SEQ;
-- DROP SEQUENCE RESULTS_SEQ;

-- ============================================================================
-- TABLE: USERS
-- ============================================================================
CREATE TABLE USERS (
    ID        NUMBER PRIMARY KEY,
    NAME      VARCHAR2(100)  NOT NULL,
    EMAIL     VARCHAR2(150)  NOT NULL UNIQUE,
    PASSWORD  VARCHAR2(100)  NOT NULL
);

CREATE SEQUENCE USERS_SEQ START WITH 1 INCREMENT BY 1;

-- ============================================================================
-- TABLE: QUESTIONS
-- ============================================================================
CREATE TABLE QUESTIONS (
    QUESTION_ID     NUMBER PRIMARY KEY,
    SUBJECT         VARCHAR2(50)   NOT NULL,
    QUESTION        VARCHAR2(500)  NOT NULL,
    OPTION1         VARCHAR2(200)  NOT NULL,
    OPTION2         VARCHAR2(200)  NOT NULL,
    OPTION3         VARCHAR2(200)  NOT NULL,
    OPTION4         VARCHAR2(200)  NOT NULL,
    CORRECT_OPTION  NUMBER(1)      NOT NULL CHECK (CORRECT_OPTION BETWEEN 1 AND 4),
    EXPLANATION     VARCHAR2(500)
);

CREATE SEQUENCE QUESTIONS_SEQ START WITH 1 INCREMENT BY 1;

CREATE INDEX IDX_QUESTIONS_SUBJECT ON QUESTIONS (SUBJECT);

-- ============================================================================
-- TABLE: RESULTS
-- ============================================================================
CREATE TABLE RESULTS (
    RESULT_ID        NUMBER PRIMARY KEY,
    USER_EMAIL       VARCHAR2(150)  NOT NULL,
    SUBJECT          VARCHAR2(50)   NOT NULL,
    SCORE            NUMBER         NOT NULL,
    TOTAL_QUESTIONS  NUMBER         NOT NULL,
    DATE_TIME        TIMESTAMP      DEFAULT SYSTIMESTAMP,
    CONSTRAINT FK_RESULTS_USER_EMAIL FOREIGN KEY (USER_EMAIL) REFERENCES USERS (EMAIL)
);

CREATE SEQUENCE RESULTS_SEQ START WITH 1 INCREMENT BY 1;

CREATE INDEX IDX_RESULTS_EMAIL ON RESULTS (USER_EMAIL);

COMMIT;
