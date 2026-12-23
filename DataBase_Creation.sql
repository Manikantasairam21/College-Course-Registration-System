-- Project: College Course Registration System
-- Author: Manikanta Sairam Adapa

CREATE DATABASE CollegeRegistrationDB;

USE CollegeRegistrationDB;

-- 1. Department Table

CREATE TABLE Department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    hod_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- 2. Faculty Table

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    department_id INT NOT NULL,
    faculty_name VARCHAR(100) NOT NULL,
    designation VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    experience INT NOT NULL,
    CHECK (experience >= 0),
    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

-- 3. Student Table

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    department_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

-- 4. Course Table

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    department_id INT NOT NULL,
    faculty_id INT NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    CHECK (credits > 0),
    FOREIGN KEY (department_id)
        REFERENCES Department(department_id),
    FOREIGN KEY (faculty_id)
        REFERENCES Faculty(faculty_id)
);

-- 5. Semester Table

CREATE TABLE Semester (
    semester_id INT PRIMARY KEY AUTO_INCREMENT,
    semester_name VARCHAR(50) NOT NULL,
    academic_year VARCHAR(20) NOT NULL
);

-- 6. Enrollment Table

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id)
        REFERENCES Student(student_id),
    FOREIGN KEY (course_id)
        REFERENCES Course(course_id),
    FOREIGN KEY (semester_id)
        REFERENCES Semester(semester_id),
    UNIQUE (student_id, course_id, semester_id)
);

-- 7. Exam Table

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    exam_date DATE NOT NULL,
    exam_type VARCHAR(50) NOT NULL,
    max_marks INT NOT NULL,
    CHECK (max_marks > 0),
    FOREIGN KEY (enrollment_id)
        REFERENCES Enrollment(enrollment_id)
);

-- 8. Result Table

CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    exam_id INT NOT NULL UNIQUE,
    marks_obtained DECIMAL(5,2) NOT NULL,
    grade VARCHAR(5),
    result_status VARCHAR(10),
    CHECK (result_status IN ('Pass', 'Fail')),
    FOREIGN KEY (exam_id)
        REFERENCES Exam(exam_id)
);

-- 9. Enrollment Log Table

CREATE TABLE Enrollment_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL
);

-- Display all tables

SHOW TABLES;
