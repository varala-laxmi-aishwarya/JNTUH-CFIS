-- Babu's row (D1: r | D2: r | P1: r,e | P2: r,e)

GRANT SELECT ON dbs_matrix_dac.D1 TO 'Babu'@'localhost';
GRANT SELECT ON dbs_matrix_dac.D2 TO 'Babu'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_matrix_dac.P1 TO 'Babu'@'localhost';
GRANT EXECUTE ON PROCEDURE dbs_matrix_dac.P2 TO 'Babu'@'localhost';

FLUSH PRIVILEGES;
SHOW GRANTS FOR 'Babu'@'localhost';