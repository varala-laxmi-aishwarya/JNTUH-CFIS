USE university_database;

-- Course Table
CREATE TABLE course (
    course_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100),
    dept_name VARCHAR(50),
    credits INT,
    FOREIGN KEY (dept_name) REFERENCES department(dept_name) ON DELETE SET NULL
);

-- Course Inserts
INSERT INTO course VALUES ('CS-101', 'Intro to Computer Science', 'Comp. Sci.', 4);
INSERT INTO course VALUES ('CS-102', 'Data Structures', 'Comp. Sci.', 4);
INSERT INTO course VALUES ('HIS-351', 'World History', 'History', 3);

select * from course;