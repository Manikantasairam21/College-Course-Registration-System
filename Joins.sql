-- Project: College Course Registration System
-- Author: Manikanta Sairam Adapa
-- SQL Concept: JOINs
-- Total Queries: 10

USE CollegeRegistrationDB;


-- QUERY 1
-- Purpose: Display the student name, department name,
-- phone number and email of all students using INNER JOIN.

SELECT s.student_name, d.department_name, s.phone, s.email
FROM Student s
JOIN Department d
ON s.department_id = d.department_id;


-- QUERY 2
-- Purpose: Display all faculty members along with their
-- respective department names and designations.

SELECT f.faculty_name, d.department_name, f.designation
FROM Faculty f
JOIN Department d
ON f.department_id = d.department_id;


-- QUERY 3
-- Purpose: Display the course name, credits, department
-- name and faculty name for all available courses.

SELECT c.course_name, c.credits, d.department_name, f.faculty_name
FROM Course c
JOIN Department d
ON c.department_id = d.department_id
JOIN Faculty f
ON c.faculty_id = f.faculty_id;


-- QUERY 4
-- Purpose: Display the student name, course name,
-- semester name and enrollment date for all enrolled students.

SELECT s.student_name, c.course_name,
       sem.semester_name, e.enrollment_date
FROM Enrollment e
JOIN Student s
ON e.student_id = s.student_id
JOIN Course c
ON e.course_id = c.course_id
JOIN Semester sem
ON e.semester_id = sem.semester_id;


-- QUERY 5
-- Purpose: Display all students along with their department
-- names, including students who are not enrolled in any course.

SELECT DISTINCT s.student_name, d.department_name
FROM Student s
LEFT JOIN Enrollment e
ON e.student_id = s.student_id
LEFT JOIN Department d
ON s.department_id = d.department_id;


-- QUERY 6
-- Purpose: Display the faculty name, department name,
-- course name and credits for all courses handled
-- by each faculty member.

SELECT f.faculty_name, d.department_name,
       c.course_name, c.credits
FROM Faculty f
JOIN Course c
ON c.faculty_id = f.faculty_id
JOIN Department d
ON f.department_id = d.department_id;


-- QUERY 7
-- Purpose: Display the student name, course name,
-- exam date, exam type and maximum marks for all
-- students who have attended exams.

SELECT s.student_name, c.course_name,
       ex.exam_date, ex.exam_type, ex.max_marks
FROM Enrollment e
JOIN Student s
ON s.student_id = e.student_id
JOIN Course c
ON c.course_id = e.course_id
JOIN Exam ex
ON ex.enrollment_id = e.enrollment_id;


-- QUERY 8
-- Purpose: Display the student name, course name,
-- marks obtained, grade and result status for all
-- students who have completed exams.

SELECT s.student_name, c.course_name,
       r.marks_obtained, r.grade, r.result_status
FROM Enrollment e
JOIN Student s
ON s.student_id = e.student_id
JOIN Course c
ON c.course_id = e.course_id
JOIN Exam ex
ON ex.enrollment_id = e.enrollment_id
JOIN Result r
ON r.exam_id = ex.exam_id;


-- QUERY 9
-- Purpose: Display the department name, student name,
-- course name and semester name for students enrolled
-- in courses belonging to their respective departments.

SELECT d.department_name, s.student_name,
       c.course_name, sem.semester_name
FROM Enrollment e
JOIN Student s
ON s.student_id = e.student_id
JOIN Department d
ON s.department_id = d.department_id
JOIN Course c
ON c.course_id = e.course_id
JOIN Semester sem
ON sem.semester_id = e.semester_id
WHERE s.department_id = c.department_id;


-- QUERY 10
-- Purpose: Display the student name, department name,
-- course name, faculty name, semester name, exam type,
-- marks obtained and grade using the necessary joins
-- across the database.

SELECT s.student_name, d.department_name,
       c.course_name, f.faculty_name,
       sem.semester_name, ex.exam_type,
       r.marks_obtained, r.grade
FROM Enrollment e
JOIN Student s
ON s.student_id = e.student_id
JOIN Department d
ON s.department_id = d.department_id
JOIN Course c
ON c.course_id = e.course_id
JOIN Faculty f
ON f.faculty_id = c.faculty_id
JOIN Semester sem
ON sem.semester_id = e.semester_id
JOIN Exam ex
ON e.enrollment_id = ex.enrollment_id
JOIN Result r
ON r.exam_id = ex.exam_id;


-- END OF JOIN QUERIES
