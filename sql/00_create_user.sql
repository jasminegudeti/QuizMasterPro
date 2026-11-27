-- ============================================================================
-- QuizMaster Pro - Database User / Schema Creation
-- ============================================================================
-- Run this script as SYSTEM (or SYS AS SYSDBA) in Oracle Database XE
-- BEFORE running 01_create_schema.sql and 02_insert_questions.sql.
--
-- Connect example (SQL*Plus / SQL Developer):
--   sqlplus system/<your_system_password>@localhost:1521/xe
-- ============================================================================

-- Create a dedicated schema/user for the application
CREATE USER quizmaster IDENTIFIED BY quizmaster;

-- Grant the privileges required to build and run the app
GRANT CONNECT, RESOURCE TO quizmaster;
GRANT CREATE SESSION TO quizmaster;
GRANT CREATE TABLE TO quizmaster;
GRANT CREATE SEQUENCE TO quizmaster;
GRANT CREATE VIEW TO quizmaster;
GRANT UNLIMITED TABLESPACE TO quizmaster;

-- Now connect as quizmaster/quizmaster and run:
--   01_create_schema.sql
--   02_insert_questions.sql
--   03_sample_users.sql (optional test account)
