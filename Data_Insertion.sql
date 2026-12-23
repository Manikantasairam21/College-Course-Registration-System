-- Project: College Course Registration System
-- Author: Manikanta Sairam Adapa
-- Sample Data Insertion

USE CollegeRegistrationDB;

-- 1. Department Table

INSERT INTO Department
(department_id, department_name, hod_name, location)
VALUES
(1, 'Computer Science', 'Dr. Ravi Kumar', 'Block A'),
(2, 'Electronics', 'Dr. Suresh Babu', 'Block B'),
(3, 'Mechanical', 'Dr. Ramesh Rao', 'Block C'),
(4, 'Civil', 'Dr. Prasad', 'Block D');


-- 2. Faculty Table

INSERT INTO Faculty
(faculty_id, department_id, faculty_name, designation, phone, experience)
VALUES
(101, 1, 'Ravi Kumar', 'Professor', '9100000101', 20),
(102, 1, 'Anil Kumar', 'Associate Professor', '9100000102', 12),
(103, 1, 'Priya Sharma', 'Assistant Professor', '9100000103', 5),
(104, 2, 'Suresh Babu', 'Professor', '9100000104', 18),
(105, 2, 'Divya Reddy', 'Assistant Professor', '9100000105', 4),
(106, 3, 'Ramesh Rao', 'Professor', '9100000106', 22),
(107, 3, 'Kiran Kumar', 'Assistant Professor', '9100000107', 3),
(108, 4, 'Prasad', 'Associate Professor', '9100000108', 15);


-- 3. Student Table

INSERT INTO Student
(student_id, department_id, student_name, gender, phone, email)
VALUES
(201, 1, 'Abhinav', 'Male', '9200000201', 'abhinav@example.com'),
(202, 1, 'Anjali', 'Female', '9200000202', 'anjali@example.com'),
(203, 1, 'Rahul', 'Male', '9200000203', 'rahul@example.com'),
(204, 1, 'Priyanka', 'Female', '9200000204', 'priyanka@example.com'),
(205, 2, 'Kiran', 'Male', '9200000205', 'kiran@example.com'),
(206, 2, 'Divya', 'Female', '9200000206', 'divya@example.com'),
(207, 2, 'Rohit', 'Male', '9200000207', 'rohit@example.com'),
(208, 3, 'Ramesh', 'Male', '9200000208', 'ramesh@example.com'),
(209, 3, 'Pooja', 'Female', '9200000209', 'pooja@example.com'),
(210, 4, 'Naveen', 'Male', '9200000210', 'naveen@example.com');


-- 4. Course Table

INSERT INTO Course
(course_id, department_id, faculty_id, course_name, credits)
VALUES
(301, 1, 101, 'Java Programming', 4),
(302, 1, 102, 'Database Management Systems', 4),
(303, 1, 101, 'Data Structures', 5),
(304, 1, 102, 'Web Technologies', 3),
(305, 2, 104, 'Digital Electronics', 4),
(306, 2, 105, 'Communication Systems', 3),
(307, 3, 106, 'Thermodynamics', 4),
(308, 3, 106, 'Machine Design', 5),
(309, 4, 108, 'Structural Engineering', 4),
(310, 4, 108, 'Surveying', 2);


-- 5. Semester Table

INSERT INTO Semester
(semester_id, semester_name, academic_year)
VALUES
(401, 'Semester 1', '2025-2026'),
(402, 'Semester 2', '2025-2026');


-- 6. Enrollment Table

INSERT INTO Enrollment
(enrollment_id, student_id, course_id, semester_id, enrollment_date)
VALUES
(501, 201, 301, 401, '2025-07-10'),
(502, 201, 302, 401, '2025-07-10'),
(503, 201, 303, 402, '2026-01-10'),
(504, 201, 304, 402, '2026-01-10'),
(505, 202, 301, 401, '2025-07-11'),
(506, 202, 302, 401, '2025-07-11'),
(507, 203, 301, 401, '2025-07-12'),
(508, 203, 303, 402, '2026-01-12'),
(509, 205, 305, 401, '2025-07-10'),
(510, 205, 306, 402, '2026-01-10'),
(511, 206, 305, 401, '2025-07-11'),
(512, 208, 307, 401, '2025-07-10'),
(513, 208, 308, 402, '2026-01-10'),
(514, 209, 307, 401, '2025-07-12'),
(515, 210, 309, 401, '2025-07-13');


-- 7. Exam Table

INSERT INTO Exam
(exam_id, enrollment_id, exam_date, exam_type, max_marks)
VALUES
(601, 501, '2025-12-15', 'Semester End Exam', 100),
(602, 502, '2025-12-16', 'Semester End Exam', 100),
(603, 503, '2026-06-15', 'Semester End Exam', 100),
(604, 504, '2026-03-15', 'Mid Exam', 50),
(605, 505, '2025-12-15', 'Semester End Exam', 100),
(606, 506, '2025-12-16', 'Semester End Exam', 100),
(607, 507, '2025-12-15', 'Semester End Exam', 100),
(608, 509, '2025-12-17', 'Semester End Exam', 100),
(609, 510, '2026-03-16', 'Mid Exam', 50),
(610, 512, '2025-12-18', 'Semester End Exam', 100),
(611, 513, '2026-06-18', 'Semester End Exam', 100),
(612, 515, '2025-12-19', 'Semester End Exam', 100);


-- 8. Result Table

INSERT INTO Result
(result_id, exam_id, marks_obtained, grade, result_status)
VALUES
(701, 601, 95, 'A+', 'Pass'),
(702, 602, 85, 'A', 'Pass'),
(703, 603, 92, 'A+', 'Pass'),
(704, 604, 42, 'A', 'Pass'),
(705, 605, 78, 'B+', 'Pass'),
(706, 606, 65, 'B', 'Pass'),
(707, 607, 32, 'F', 'Fail'),
(708, 608, 88, 'A', 'Pass'),
(709, 609, 18, 'F', 'Fail'),
(710, 610, 75, 'B+', 'Pass'),
(711, 611, 35, 'F', 'Fail'),
(712, 612, 82, 'A', 'Pass');


-- 9. Display All Table Records

SELECT * FROM Department;
SELECT * FROM Faculty;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Semester;
SELECT * FROM Enrollment;
SELECT * FROM Exam;
SELECT * FROM Result;
SELECT * FROM Enrollment_Log;
