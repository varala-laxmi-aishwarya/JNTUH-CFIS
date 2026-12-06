# Create the Classified Objects Table
# Store classified exam documents with their sensitivity labels

USE dbs_mac_lab;

CREATE TABLE ExamDocs (
    DocID         INT PRIMARY KEY,
    Title         VARCHAR(100) NOT NULL,
    Content       VARCHAR(200) NOT NULL,
    ClassLabel    VARCHAR(20) NOT NULL,
    ClassLevel    INT NOT NULL,
    LastUpdatedBy VARCHAR(50) NOT NULL
);