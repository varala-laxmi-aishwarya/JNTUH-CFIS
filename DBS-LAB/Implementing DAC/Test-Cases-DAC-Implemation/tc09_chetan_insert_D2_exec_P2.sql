-- Test Case 9: Can Chetan add Dinesh's fee receipt to D2, read D2, and execute P2? (Allowed: r,w on D2; r,e on P2)

USE dbs_matrix_dac;
INSERT INTO D2 (DocID, Info) VALUES
    (4, 'Dinesh - Roll 25CS04: Exam Fee Paid');
SELECT * FROM D2;
CALL P2();