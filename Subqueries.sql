-- Project: College Course Registration System
-- Author: Manikanta Sairam Adapa
-- SQL Concept: Subqueries
-- Total Queries: 10

USE CollegeRegistrationDB;


-- QUERY 11
-- Purpose: Display the details of students who belong
-- to the department named 'Computer Science'.

SELECT * FROM Student
WHERE department_id = (
    SELECT department_id FROM Department
    WHERE department_name = 'Computer Science'
);


-- QUERY 12
-- Purpose: Display the details of courses whose credits
-- are greater than the average credits of all courses.

SELECT * FROM Course
WHERE credits > (
    SELECT AVG(credits) FROM Course
);


-- QUERY 13
-- Purpose: Display the faculty members whose experience
-- is greater than the average experience of all faculty members.

SELECT * FROM Faculty
WHERE experience > (
    SELECT AVG(experience) FROM Faculty
);


-- QUERY 14
-- Purpose: Display the students who have enrolled
-- in at least one course using the IN operator.

SELECT student_name FROM Student
WHERE student_id IN (
    SELECT student_id FROM Enrollment
);


-- QUERY 15
-- Purpose: Display the courses that have never been
-- selected by any student for enrollment.

SELECT course_name FROM Course
WHERE course_id NOT IN (
    SELECT course_id FROM Enrollment
);


-- QUERY 16
-- Purpose: Display the student details of students
-- who have obtained marks greater than the average
-- marks obtained in all exams.

SELECT * FROM Student
WHERE student_id IN (
    SELECT student_id FROM Enrollment
    WHERE enrollment_id IN (
        SELECT enrollment_id FROM Exam
        WHERE exam_id IN (
            SELECT exam_id FROM Result
            WHERE marks_obtained > (
                SELECT AVG(marks_obtained) FROM Result
            )
        )
    )
);


-- QUERY 17
-- Purpose: Display the course details having the
-- highest number of credits using a subquery.

SELECT * FROM Course
WHERE credits = (
    SELECT MAX(credits) FROM Course
);


-- QUERY 18
-- Purpose: Display the faculty members who are handling
-- at least one course using the EXISTS operator.

SELECT * FROM Faculty f
WHERE EXISTS (
    SELECT 1 FROM Course c
    WHERE c.faculty_id = f.faculty_id
);


-- QUERY 19
-- Purpose: Display the students who have enrolled in
-- all the courses offered by their respective departments.

SELECT * FROM Student s
WHERE (
    SELECT COUNT(DISTINCT e.course_id)
    FROM Enrollment e
    JOIN Course c
    ON c.course_id = e.course_id
    WHERE s.student_id = e.student_id
    AND c.department_id = s.department_id
) = (
    SELECT COUNT(*) FROM Course c
    WHERE c.department_id = s.department_id
);


-- QUERY 20
-- Purpose: Display the department name and department ID
-- of the department that has the highest number of students.

SELECT d.department_name, d.department_id
FROM Department d
JOIN Student s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(s.student_id) = (
    SELECT MAX(st_count)
    FROM (
        SELECT COUNT(*) AS st_count
        FROM Student
        GROUP BY department_id
    ) AS Temp
);


-- END OF SUBQUERIES
