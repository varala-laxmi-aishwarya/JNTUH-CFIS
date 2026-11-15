USE university_database;

-- Prerequisite Table
CREATE TABLE prereq (
    course_id VARCHAR(10),
    prereq_id VARCHAR(10),
    PRIMARY KEY (course_id, prereq_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id) ON DELETE CASCADE,
    FOREIGN KEY (prereq_id) REFERENCES course(course_id) ON DELETE CASCADE
);

-- Prerequisite Inserts
INSERT INTO prereq VALUES ('CS-102', 'CS-101');

select * from prereq;