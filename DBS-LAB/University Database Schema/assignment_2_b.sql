-- Assignment - 2.b
-- 1. Find the id and title of all courses which do not require any prerequisites.
SELECT course_id, title 
FROM course 
WHERE course_id NOT IN (SELECT course_id FROM prereq);

-- 2.  Find the names of students who have not taken any biology dept courses.
SELECT name 
FROM student 
WHERE ID NOT IN (
    SELECT t.ID 
    FROM takes t 
    JOIN course c ON t.course_id = c.course_id 
    WHERE c.dept_name = 'Biology'
);

-- 3. Write SQL update queries to perform the following:
-- (i) Write an SQL update query to give a 10% hike to all instructors.
UPDATE instructor 
SET salary = salary * 1.10;

-- (ii)Increase the tot_creds of all students who have taken the course titled "Genetics" by the number of credits associated with that course.
INSERT INTO student VALUES ('00128', 'Tanaka', 'Comp. Sci.', 100);
INSERT INTO course VALUES ('BIO-101', 'Genetics', 'Biology', 3);
INSERT INTO section VALUES ('BIO-101', '1', 'Fall', 2009, 'Taylor', '3128');
INSERT INTO takes VALUES ('00128', 'BIO-101', '1', 'Fall', 2009, 'A');

UPDATE student s
SET s.tot_cred = s.tot_cred + (
    SELECT DISTINCT c.credits 
    FROM takes t 
    JOIN course c ON t.course_id = c.course_id 
    WHERE t.ID = s.ID AND c.title = 'Genetics'
)
WHERE s.ID IN (
    SELECT t.ID 
    FROM takes t 
    JOIN course c ON t.course_id = c.course_id 
    WHERE c.title = 'Genetics'
);

-- (iii) For all instructors who are advisors of at least 2 students, increase their salary by 50000.
INSERT INTO instructor VALUES ('10101', 'Srinivasan', 'Comp. Sci.', 60000);
INSERT INTO student VALUES ('00128', 'Tanaka', 'Comp. Sci.', 100);
INSERT INTO student VALUES ('00199', 'Zhang', 'Comp. Sci.', 90);
INSERT INTO advisor VALUES ('00128', '10101');
INSERT INTO advisor VALUES ('00199', '10101');

UPDATE instructor 
SET salary = salary + 50000 
WHERE ID IN (
    SELECT i_id 
    FROM advisor 
    GROUP BY i_id 
    HAVING COUNT(s_id) >= 2
);

-- (iv) Set the credits to 2 for all courses which have less than 5 students taking them (across all sections for the course, across all years/semesters).
INSERT INTO course VALUES ('CS-301', 'Advanced Algorithms', 'Comp. Sci.', 4);
INSERT INTO student VALUES ('00128', 'Tanaka', 'Comp. Sci.', 100);
INSERT INTO section VALUES ('CS-301', '1', 'Fall', 2009, 'Taylor', '3128');
INSERT INTO takes VALUES ('00128', 'CS-301', '1', 'Fall', 2009, 'A');

UPDATE course 
SET credits = 2 
WHERE course_id IN (
    SELECT c.course_id 
    FROM course c 
    LEFT JOIN takes t ON c.course_id = t.course_id 
    GROUP BY c.course_id 
    HAVING COUNT(t.ID) < 5
);