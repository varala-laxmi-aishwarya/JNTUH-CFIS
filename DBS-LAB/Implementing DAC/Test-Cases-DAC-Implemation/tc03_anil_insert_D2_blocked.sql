-- Test Case 3: Can Anil insert a fee receipt record into D2? (Blocked: only r on D2, no w)

USE dbs_matrix_dac;
INSERT INTO D2 (DocID, Info) VALUES
    (9, 'Anil - Unauthorized Fee Entry');