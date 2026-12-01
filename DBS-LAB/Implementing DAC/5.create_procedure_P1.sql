USE dbs_matrix_dac;

DELIMITER $$

CREATE PROCEDURE P1()
BEGIN
    SELECT 'Executing P1' AS StatusMsg;
END $$

DELIMITER ;