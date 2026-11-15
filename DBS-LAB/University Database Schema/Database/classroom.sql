USE university_database;

-- Classroom Table
CREATE TABLE classroom (
    building VARCHAR(50),
    room_no VARCHAR(10),
    capacity INT,
    PRIMARY KEY (building, room_no)
);

-- Classroom Inserts
INSERT INTO classroom VALUES ('Taylor', '3128', 50);
INSERT INTO classroom VALUES ('Watson', '120', 30);

select * from classroom;

