USE university_database;

-- Department Table
CREATE TABLE department (
    dept_name VARCHAR(50) PRIMARY KEY,
    building VARCHAR(50),
    budget DECIMAL(12,2)
);

-- Department Inserts
INSERT INTO department VALUES ('Comp. Sci.', 'Taylor', 100000);
INSERT INTO department VALUES ('Physics', 'Watson', 70000);
INSERT INTO department VALUES ('History', 'Painter', 50000);

select * from department;