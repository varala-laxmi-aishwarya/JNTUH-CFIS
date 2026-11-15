-- Assignment - 1

-- 1. Find the names of all the students whose total credits are greater than 100.
SELECT name 
FROM student 
WHERE tot_cred > 100;

-- 2. Find the course id and grades of all courses taken by any student named 'Tanaka'.
SELECT t.course_id, t.grade 
FROM takes t 
JOIN student s ON t.ID = s.ID 
WHERE s.name = 'Tanaka';

-- 3. Find the ID and name of instructors who have taught a course in the Comp. Sci. department, even if they are themselves not from the Comp. Sci. department.
-- Insert an instructor from Physics
INSERT INTO instructor VALUES ('12121', 'Einstein', 'Physics', 95000);

-- Insert a Comp. Sci. course if not already present
INSERT INTO course VALUES ('CS-102', 'Data Structures', 'Comp. Sci.', 4);

-- Insert section and teaching record mapping the Physics instructor to the CS course
INSERT INTO section VALUES ('CS-102', '1', 'Spring', 2009, 'Watson', '120');
INSERT INTO teaches VALUES ('12121', 'CS-102', '1', 'Spring', 2009);

SELECT DISTINCT i.ID, i.name 
FROM instructor i 
JOIN teaches t ON i.ID = t.ID 
JOIN course c ON t.course_id = c.course_id 
WHERE c.dept_name = 'Comp. Sci.';

-- 4. Find the courses which are offered in both 'Fall' and 'Spring' semester (not necessarily in the same year).
INSERT INTO section VALUES ('CS-101', '1', 'Fall', 2009, 'Taylor', '3128');
INSERT INTO section VALUES ('CS-101', '1', 'Spring', 2009, 'Taylor', '3128');

SELECT DISTINCT c.course_id, c.title
FROM course c
JOIN section s1 ON c.course_id = s1.course_id AND s1.semester = 'Fall'
JOIN section s2 ON c.course_id = s2.course_id AND s2.semester = 'Spring';

-- 5. Find the names of all the instructors from Comp. Sci. department.
SELECT name 
FROM instructor 
WHERE dept_name = 'Comp. Sci.';

-- 6. Find the course id and titles of all courses taught by an instructor named 'Srinivasan'.
SELECT DISTINCT c.course_id, c.title 
FROM course c 
JOIN teaches t ON c.course_id = t.course_id 
JOIN instructor i ON t.ID = i.ID 
WHERE i.name = 'Srinivasan';

-- 7. Find names of instructors who have taught at least one course in Spring 2009.
SELECT DISTINCT i.name 
FROM instructor i 
JOIN teaches t ON i.ID = t.ID 
WHERE t.semester = 'Spring' AND t.year = 2009;
