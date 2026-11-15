USE university_database;

-- Student Table
CREATE TABLE student (
    ID VARCHAR(10) PRIMARY KEY,
    name VARCHAR(50),
    dept_name VARCHAR(50),
    tot_cred INT,
    FOREIGN KEY (dept_name) REFERENCES department(dept_name) ON DELETE SET NULL
);

-- Student Inserts
INSERT INTO student VALUES ('00128', 'Tanaka', 'Comp. Sci.', 105);
INSERT INTO student VALUES ('00199', 'Zhang', 'Comp. Sci.', 90);

select * from student;