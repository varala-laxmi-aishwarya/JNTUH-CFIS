-- ============================================================================
-- Test Case MAC-07: Dinesh attempts direct SELECT on ExamDocs table
-- Purpose: Verifies that subjects cannot bypass MAC procedures by querying
--          underlying tables directly (no direct SELECT privilege granted).
-- ============================================================================

USE dbs_mac_lab;
SELECT CURRENT_USER() AS LoggedInUser;
SELECT * FROM ExamDocs;

/*
EXPECTED OUTPUT:
1. Result Grid 1 (SELECT CURRENT_USER() AS LoggedInUser):
   LoggedInUser
   ----------------
   Dinesh@localhost

2. Action Output (SELECT * FROM ExamDocs):
   Error Code: 1142. SELECT command denied to user 'Dinesh'@'localhost' for table 'examdocs'
*/