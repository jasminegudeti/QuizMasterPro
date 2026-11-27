-- ============================================================================
-- QuizMaster Pro - Optional Sample Test User
-- ============================================================================
-- NOTE: Passwords are stored in plain text in this sample project for
-- simplicity/learning purposes only. See README.md for notes on adding
-- password hashing (e.g. BCrypt) for production use.
-- ============================================================================

INSERT INTO USERS (ID, NAME, EMAIL, PASSWORD)
VALUES (USERS_SEQ.NEXTVAL, 'Test User', 'test@quizmaster.com', 'test123');

COMMIT;

-- You can now login with:
--   Email:    test@quizmaster.com
--   Password: test123
