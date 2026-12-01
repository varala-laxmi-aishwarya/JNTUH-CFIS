-- Dinesh's row (D1: - | D2: - | P1: r,w,e | P2: r,w,e — ALTER ROUTINE

GRANT EXECUTE, ALTER ROUTINE ON PROCEDURE dbs_matrix_dac.P1 TO 'Dinesh'@'localhost';
GRANT EXECUTE, ALTER ROUTINE ON PROCEDURE dbs_matrix_dac.P2 TO 'Dinesh'@'localhost';

FLUSH PRIVILEGES;
SHOW GRANTS FOR 'Dinesh'@'localhost';