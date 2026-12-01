-- Anil's row (D1: r,w | D2: r | P1: e | P2: -)

GRANT SELECT, INSERT, UPDATE, DELETE ON dbs_matrix_dac.D1 TO 'Anil'@'localhost';
GRANT SELECT ON dbs_matrix_dac.D2 TO 'Anil'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_matrix_dac.P1 TO 'Anil'@'localhost';

FLUSH PRIVILEGES;
SHOW GRANTS FOR 'Anil'@'localhost';