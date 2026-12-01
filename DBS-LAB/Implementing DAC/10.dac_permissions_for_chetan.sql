-- Chetan's row (D1: - | D2: r,w | P1: - | P2: r,e)

GRANT SELECT, INSERT, UPDATE, DELETE ON dbs_matrix_dac.D2 TO 'Chetan'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_matrix_dac.P2 TO 'Chetan'@'localhost';

FLUSH PRIVILEGES;
SHOW GRANTS FOR 'Chetan'@'localhost';