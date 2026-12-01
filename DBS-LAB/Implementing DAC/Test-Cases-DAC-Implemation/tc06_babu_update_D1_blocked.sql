-- Test Case 6: Can Babu update his exam hall assignment in D1? (Blocked: only r on D1, no w)

USE dbs_matrix_dac;
UPDATE D1 SET Info = 'Babu - Roll 25CS02: DBMS Exam Hall-A' WHERE DocID = 2;

SELECT * FROM D1;