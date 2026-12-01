-- Test Case 7: Can Babu execute both stored procedures P1 and P2? (Allowed: r,e on P1 and P2)

USE dbs_matrix_dac;
CALL P1();
CALL P2();