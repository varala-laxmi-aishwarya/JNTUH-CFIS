USE dbs_matrix_dac;

-- Initial 3 members in D1 (Hall Tickets)
INSERT INTO D1 (DocID, Info) VALUES
    (1, 'Anil - Roll 25CS01: DBMS Exam Hall-A'),
    (2, 'Babu - Roll 25CS02: DBMS Exam Hall-A'),
    (3, 'Chetan - Roll 25CS03: DBMS Exam Hall-B');

-- Initial 3 members in D2 (Fee Receipts)
INSERT INTO D2 (DocID, Info) VALUES
    (1, 'Anil - Roll 25CS01: Exam Fee Paid'),
    (2, 'Babu - Roll 25CS02: Exam Fee Paid'),
    (3, 'Chetan - Roll 25CS03: Exam Fee Not Paid');

SELECT * FROM D1;
SELECT * FROM D2;