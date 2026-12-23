-- Project: College Course Registration System
-- Author: Manikanta Sairam Adapa
-- SQL Concept: Stored Procedures
-- Total Stored Procedures: 5

USE CollegeRegistrationDB;


-- QUERY 26
-- Purpose: Create a stored procedure that accepts a student
-- ID as input and displays the student's name, department
-- name, enrolled course names and semester details.

DELIMITER //

CREATE PROCEDURE get_student_enrollment(IN sid INT)
BEGIN
    SELECT s.student_name, d.department_name,
           c.course_name, sem.semester_name,
           sem.academic_year
    FROM Student s
    JOIN Department d
    ON s.department_id = d.department_id
    JOIN Enrollment e
    ON s.student_id = e.student_id
    JOIN Course c
    ON e.course_id = c.course_id
    JOIN Semester sem
    ON e.semester_id = sem.semester_id
    WHERE s.student_id = sid;
END //

DELIMITER ;

-- Execution

CALL get_student_enrollment(201);


-- QUERY 27
-- Purpose: Create a stored procedure that accepts a
-- department ID as input and displays the department
-- name along with the total number of students
-- belonging to that department.

DELIMITER //

CREATE PROCEDURE get_department_student_count(IN did INT)
BEGIN
    SELECT d.department_name,
           COUNT(s.student_id) AS total_students
    FROM Department d
    LEFT JOIN Student s
    ON d.department_id = s.department_id
    WHERE d.department_id = did
    GROUP BY d.department_id, d.department_name;
END //

DELIMITER ;

-- Execution

CALL get_department_student_count(1);


-- QUERY 28
-- Purpose: Create a stored procedure that accepts a
-- course ID as input and displays the student details
-- of the student who obtained the highest marks
-- in that course.

DELIMITER //

CREATE PROCEDURE get_course_topper(IN cid INT)
BEGIN
    SELECT DISTINCT s.*, r.marks_obtained
    FROM Student s
    JOIN Enrollment e
    ON s.student_id = e.student_id
    JOIN Exam ex
    ON e.enrollment_id = ex.enrollment_id
    JOIN Result r
    ON ex.exam_id = r.exam_id
    WHERE e.course_id = cid
    AND r.marks_obtained = (
        SELECT MAX(r2.marks_obtained)
        FROM Result r2
        JOIN Exam ex2
        ON r2.exam_id = ex2.exam_id
        JOIN Enrollment e2
        ON ex2.enrollment_id = e2.enrollment_id
        WHERE e2.course_id = cid
    );
END //

DELIMITER ;

-- Execution

CALL get_course_topper(301);


-- QUERY 29
-- Purpose: Create a stored procedure that accepts a
-- course ID as input and displays the course name
-- along with the total number of students enrolled
-- in that course.

DELIMITER //

CREATE PROCEDURE get_course_student_count(IN cid INT)
BEGIN
    SELECT c.course_name,
           COUNT(DISTINCT e.student_id) AS total_students
    FROM Course c
    LEFT JOIN Enrollment e
    ON c.course_id = e.course_id
    WHERE c.course_id = cid
    GROUP BY c.course_id, c.course_name;
END //

DELIMITER ;

-- Execution

CALL get_course_student_count(301);


-- QUERY 30
-- Purpose: Create a stored procedure that accepts a
-- student ID as input and displays the student's name,
-- course name, marks obtained, grade and result status
-- for all completed exams.

DELIMITER //

CREATE PROCEDURE get_student_results(IN sid INT)
BEGIN
    SELECT s.student_name, c.course_name,
           r.marks_obtained, r.grade, r.result_status
    FROM Student s
    JOIN Enrollment e
    ON s.student_id = e.student_id
    JOIN Course c
    ON e.course_id = c.course_id
    JOIN Exam ex
    ON e.enrollment_id = ex.enrollment_id
    JOIN Result r
    ON ex.exam_id = r.exam_id
    WHERE s.student_id = sid;
END //

DELIMITER ;

-- Execution

CALL get_student_results(201);


-- Display all stored procedures

SHOW PROCEDURE STATUS
WHERE Db = 'CollegeRegistrationDB';


-- END OF STORED PROCEDURES
