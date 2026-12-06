# Insert Subject Clearances and Classified Data
# Populate the 4 subjects (Anil, Babu, Chetan, Dinesh) and 4 sensitivity levels (1 = UNCLASSIFIED to 4 = TOP SECRET)

USE dbs_mac_lab;

INSERT INTO SubjectClearance (Username, ClearanceLabel, ClearanceLevel) VALUES
    ('Anil',   'TOP SECRET',   4),
    ('Babu',   'SECRET',       3),
    ('Chetan', 'CONFIDENTIAL', 2),
    ('Dinesh', 'UNCLASSIFIED', 1);

INSERT INTO ExamDocs (DocID, Title, Content, ClassLabel, ClassLevel, LastUpdatedBy) VALUES
    (1, 'Exam Timetable',      'DBMS Exam Date: 15-Dec-2026',          'UNCLASSIFIED', 1, 'root'),
    (2, 'Hall Allocation',     'Hall-A Invigilator & Seating List',    'CONFIDENTIAL', 2, 'root'),
    (3, 'Answer Key',          'DBMS Evaluation Scheme & Answer Key',  'SECRET',       3, 'root'),
    (4, 'Question Paper SetA', 'Set-A Final Question Paper',           'TOP SECRET',   4, 'root');

SELECT * FROM SubjectClearance;
SELECT * FROM ExamDocs;