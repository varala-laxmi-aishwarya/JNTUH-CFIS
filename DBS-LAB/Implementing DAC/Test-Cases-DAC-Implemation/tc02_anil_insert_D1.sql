-- Test Case 2: Can Anil insert Dinesh's exam hall ticket record into D1? (Allowed: w on D1)

USE dbs_matrix_dac;
INSERT INTO D1 (DocID, Info) VALUES
    (4, 'Dinesh - Roll 25CS04: DBMS Exam Hall-B');
SELECT * FROM D1;