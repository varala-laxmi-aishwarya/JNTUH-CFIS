USE university_database;

-- Teaches Table
CREATE TABLE teaches (
    ID VARCHAR(10),
    course_id VARCHAR(10),
    sec_id VARCHAR(10),
    semester VARCHAR(10),
    year INT,
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (ID) REFERENCES instructor(ID) ON DELETE CASCADE,
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year) ON DELETE CASCADE
);

-- Teaches Inserts
INSERT INTO teaches VALUES ('10101', 'CS-101', '1', 'Fall', 2009);
INSERT INTO teaches VALUES ('10101', 'CS-101', '1', 'Spring', 2009);
INSERT INTO teaches VALUES ('12121', 'CS-102', '1', 'Spring', 2009);

select * from teaches;