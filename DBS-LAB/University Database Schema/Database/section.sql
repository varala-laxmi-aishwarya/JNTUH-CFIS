USE university_database;

-- Section Table
CREATE TABLE section (
    course_id VARCHAR(10),
    sec_id VARCHAR(10),
    semester VARCHAR(10),
    year INT,
    building VARCHAR(50),
    room_no VARCHAR(10),
    PRIMARY KEY (course_id, sec_id, semester, year),
    FOREIGN KEY (course_id) REFERENCES course(course_id) ON DELETE CASCADE,
    FOREIGN KEY (building, room_no) REFERENCES classroom(building, room_no) ON DELETE SET NULL
);

-- Section Inserts
INSERT INTO section VALUES ('CS-101', '1', 'Fall', 2009, 'Taylor', '3128');
INSERT INTO section VALUES ('CS-101', '1', 'Spring', 2009, 'Taylor', '3128');
INSERT INTO section VALUES ('CS-102', '1', 'Spring', 2009, 'Watson', '120');

select * from section;