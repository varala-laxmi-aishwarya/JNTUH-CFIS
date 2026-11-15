USE university_database;

-- Instructor Table
CREATE TABLE instructor (
    ID VARCHAR(10) PRIMARY KEY,
    name VARCHAR(50),
    dept_name VARCHAR(50),
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name) ON DELETE SET NULL
);

-- Instructor Inserts
INSERT INTO instructor VALUES ('10101', 'Srinivasan', 'Comp. Sci.', 65000);
INSERT INTO instructor VALUES ('12121', 'Einstein', 'Physics', 95000);
INSERT INTO instructor VALUES ('15151', 'Mozart', 'History', 40000);
INSERT INTO instructor VALUES ('99999', 'Gold', 'Physics', 87000);

select * from instructor;