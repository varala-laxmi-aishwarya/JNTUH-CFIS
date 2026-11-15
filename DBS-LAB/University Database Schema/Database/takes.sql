USE university_database;

-- Takes Table
CREATE TABLE takes (
    ID VARCHAR(10),
    course_id VARCHAR(10),
    sec_id VARCHAR(10),
    semester VARCHAR(10),
    year INT,
    grade VARCHAR(2),
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (ID) REFERENCES student(ID) ON DELETE CASCADE,
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year) ON DELETE CASCADE
);

-- Takes Inserts
INSERT INTO takes VALUES ('00128', 'CS-101', '1', 'Fall', 2009, 'A');
INSERT INTO takes VALUES ('00128', 'CS-102', '1', 'Spring', 2009, 'B+');
INSERT INTO takes VALUES ('00199', 'CS-101', '1', 'Spring', 2009, 'F');

select * from takes;