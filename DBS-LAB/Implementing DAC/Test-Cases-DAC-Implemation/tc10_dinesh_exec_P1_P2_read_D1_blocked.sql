-- Test Case 10: Can Dinesh execute P1 & P2, and read table D1? (Allowed: r,w,e on P1 & P2; Blocked: - on D1 & D2)

USE dbs_matrix_dac;
CALL P1();
CALL P2();
SELECT * FROM D1;