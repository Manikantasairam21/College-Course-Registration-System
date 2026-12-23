-- Project: College Course Registration System
-- Author: Manikanta Sairam Adapa
-- SQL Concept: Triggers
-- Total Triggers: 5

USE CollegeRegistrationDB;


-- QUERY 21
-- Purpose: Create a BEFORE INSERT trigger on the Enrollment
-- table to prevent a student from enrolling in a course
-- if the student and course belong to different departments.

DELIMITER //

CREATE TRIGGER enrollment_department_check
BEFORE INSERT ON Enrollment
FOR EACH ROW
BEGIN
    DECLARE stu_dept INT;
    DECLARE crs_dept INT;

    SELECT department_id INTO stu_dept
    FROM Student
    WHERE student_id = NEW.student_id;

    SELECT department_id INTO crs_dept
    FROM Course
    WHERE course_id = NEW.course_id;

    IF stu_dept <> crs_dept THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Student and course must belong to the same department';
    END IF;
END //

DELIMITER ;


-- QUERY 22
-- Purpose: Create a BEFORE INSERT trigger on the Result
-- table to ensure that marks obtained are not negative
-- and do not exceed the maximum marks specified
-- in the Exam table.

DELIMITER //

CREATE TRIGGER result_marks_check
BEFORE INSERT ON Result
FOR EACH ROW
BEGIN
    DECLARE maxmarks INT;

    SELECT max_marks INTO maxmarks
    FROM Exam
    WHERE exam_id = NEW.exam_id;

    IF NEW.marks_obtained < 0
       OR NEW.marks_obtained > maxmarks THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Invalid marks: Marks must be between zero and maximum marks';
    END IF;
END //

DELIMITER ;


-- QUERY 23
-- Purpose: Create a BEFORE INSERT trigger on the Result
-- table to automatically assign the result status.
-- Students scoring at least 40% of the maximum marks
-- should be marked as Pass; otherwise, mark them as Fail.

DELIMITER //

CREATE TRIGGER assign_result_status
BEFORE INSERT ON Result
FOR EACH ROW
FOLLOWS result_marks_check
BEGIN
    DECLARE maximum_marks INT;

    SELECT max_marks INTO maximum_marks
    FROM Exam
    WHERE exam_id = NEW.exam_id;

    IF NEW.marks_obtained >= maximum_marks * 0.40 THEN
        SET NEW.result_status = 'Pass';
    ELSE
        SET NEW.result_status = 'Fail';
    END IF;
END //

DELIMITER ;


-- QUERY 24
-- Purpose: Create an AFTER INSERT trigger on the Enrollment
-- table to automatically store the enrollment ID, student ID,
-- course ID and enrollment date in the Enrollment_Log table
-- whenever a new enrollment is created.

DELIMITER //

CREATE TRIGGER log_enrollment
AFTER INSERT ON Enrollment
FOR EACH ROW
BEGIN
    INSERT INTO Enrollment_Log
    (enrollment_id, student_id, course_id, enrollment_date)
    VALUES
    (NEW.enrollment_id, NEW.student_id,
     NEW.course_id, NEW.enrollment_date);
END //

DELIMITER ;


-- QUERY 25
-- Purpose: Create a BEFORE DELETE trigger on the Course
-- table to prevent deleting a course if students
-- are already enrolled in that course.

DELIMITER //

CREATE TRIGGER prevent_course_deletion
BEFORE DELETE ON Course
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM Enrollment
        WHERE course_id = OLD.course_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Cannot delete course because students are already enrolled';
    END IF;
END //

DELIMITER ;


-- Display all triggers

SHOW TRIGGERS;


-- END OF TRIGGERS
