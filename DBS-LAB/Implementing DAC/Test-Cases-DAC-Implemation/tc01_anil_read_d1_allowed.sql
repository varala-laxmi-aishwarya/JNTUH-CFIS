-- Test Case 1: Can Anil read exam hall ticket records from D1? (Allowed: r on D1)

USE dbs_matrix_dac;
SELECT CURRENT_USER() AS LoggedInUser;
SELECT * FROM D1;
