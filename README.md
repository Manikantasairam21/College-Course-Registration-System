# 🎓 College Course Registration System

## 📌 Project Overview

The College Course Registration System is a relational database management project developed using MySQL to efficiently manage student information, departments, faculty, courses, semesters, course enrollments, examinations and academic results.

The project demonstrates the practical implementation of SQL concepts, database relationships, data integrity constraints and database automation.

## 🎯 Project Objectives

- Manage student, faculty and department information.
- Maintain course registration and semester details.
- Manage examinations and student results.
- Reduce data redundancy and maintain data consistency.
- Enforce data integrity using constraints and triggers.
- Retrieve meaningful information using SQL queries.
- Improve code reusability using stored procedures.

## 🛠️ Technologies Used

- MySQL
- SQL
- MySQL Command Line Client
- Entity Relationship Diagram (ER Diagram)

## 🗄️ Database Structure

**Database Name:** `CollegeRegistrationDB`

| Table Name | Description |
|---|---|
| Department | Stores department and HOD details |
| Faculty | Stores faculty information |
| Student | Stores student information |
| Course | Stores course details and credits |
| Semester | Stores semester and academic year details |
| Enrollment | Maintains student course registrations |
| Exam | Stores examination details |
| Result | Stores marks, grades and result status |
| Enrollment_Log | Maintains course enrollment history |

## Entity Relationship (ER) Diagram

The ER diagram represents the database structure,
primary keys, foreign keys and relationships between entities.

![ER Diagram](ER_Diagram.png)

## 🔗 Database Relationships

- Department → Student (One-to-Many)
- Department → Faculty (One-to-Many)
- Department → Course (One-to-Many)
- Faculty → Course (One-to-Many)
- Student → Enrollment (One-to-Many)
- Course → Enrollment (One-to-Many)
- Semester → Enrollment (One-to-Many)
- Enrollment → Exam (One-to-Many)
- Exam → Result (One-to-Zero-or-One)

## 📚 SQL Concepts Implemented

| SQL Concept | Number of Queries |
|---|---:|
| Joins | 10 |
| Subqueries | 10 |
| Triggers | 5 |
| Stored Procedures | 5 |
| **Total** | **30** |

### Joins

- INNER JOIN
- LEFT JOIN
- Multiple table joins

### Subqueries

- Single-row subqueries
- Multiple-row subqueries
- Nested subqueries
- Correlated subqueries
- IN, NOT IN and EXISTS operators

### Aggregate Functions

- COUNT()
- SUM()*
- AVG()
- MAX()

*SUM is a general SQL aggregate function; the main 30 queries use COUNT, AVG and MAX.*

### Constraints

- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK
- AUTO_INCREMENT (column attribute)

## ⚙️ Triggers Implemented

1. Prevent students from enrolling in courses belonging to different departments.
2. Prevent the insertion of invalid examination marks.
3. Automatically assign Pass or Fail status based on a 40% passing criterion.
4. Automatically maintain enrollment history in the Enrollment_Log table.
5. Prevent the deletion of courses that already have student enrollments.

## 🔄 Stored Procedures Implemented

1. Retrieve student enrollment and semester details.
2. Retrieve the total number of students in a department.
3. Retrieve the student with the highest marks in a particular course.
4. Retrieve the total number of students enrolled in a course.
5. Retrieve the examination results of a particular student.

## 🚀 How to Run the Project

1. Install MySQL Server.
2. Open MySQL Command Line Client or MySQL Workbench.
3. Execute the database and table creation queries.
4. Insert the sample records.
5. Execute the JOIN and subquery statements.
6. Create the triggers and stored procedures.
7. Test the queries and verify the results.

## ✨ Key Features

- Student and faculty management
- Department and course management
- Semester-wise course registration
- Examination and result management
- Automatic result status calculation
- Examination marks validation
- Enrollment history tracking
- Parameterized stored procedures
- Relational database design

## 📖 Learning Outcomes

Through this project, I gained practical knowledge of:

- Relational database design
- Entity Relationship Diagrams
- Primary and foreign key relationships
- SQL query writing
- Data integrity and constraints
- Database automation
- Complex data retrieval
- Stored procedure implementation

## 🔮 Future Enhancements

- Develop a web-based user interface.
- Integrate Java and Spring Boot with MySQL.
- Implement student and faculty authentication.
- Add attendance management.
- Implement automated grade calculation.
- Generate student performance reports.

## 👨‍💻 Author

**Manikanta Sairam Adapa**

Aspiring Java Full Stack Developer

## ⭐ Acknowledgement

I would like to express my sincere gratitude to my mentor for the valuable guidance, encouragement and support throughout the development of this project.

---

If you find this project useful, consider giving this repository a ⭐.
