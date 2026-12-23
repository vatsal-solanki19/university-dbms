# University Database Management System

## 📌 Project Overview

This is a MySQL database project based on a University Management System. It manages student details, departments, courses, instructors, and student enrollments.

## 🛠️ Technologies Used

- MySQL
- SQL
- MySQL Workbench

## 🗄️ Database Name

`university_db`

## 📂 Database Tables

### 1. Student Table

| Column Name | Data Type |
|---|---|
| stud_id | INT (Primary Key) |
| first_name | VARCHAR(30) |
| last_name | VARCHAR(30) |
| email | VARCHAR(100) |
| birthdate | DATE |
| enroll_date | DATE |

**Sample Entries:**
- Vatsal Solanki
- Trapti Solanki
- Darshan Tank
- Shradhha Tank
- Rahul Patel
- Priya Shah
- Harsh Mehta
- Neha Joshi
- Yash Desai
- Karan Parmar

### 2. Department Table

| Column Name | Data Type |
|---|---|
| dept_id | INT (Primary Key) |
| dept_name | VARCHAR(50) |

**Departments:**
- Computer Science
- Mathematics
- Information Technology
- Mechanical Engineering
- Civil Engineering
- Electronics
- Physics
- Chemistry
- Management
- Artificial Intelligence

### 3. Course Table

| Column Name | Data Type |
|---|---|
| course_id | INT (Primary Key) |
| course_name | VARCHAR(30) |
| dept_id | INT (Foreign Key) |
| credits | INT |

**Courses:**
- Introduction to SQL
- Data Structures
- Mathematics
- Calculus
- Python Programming
- Web Development
- Java Programming
- Physics
- Database Design
- Machine Learning

### 4. Instructor Table

| Column Name | Data Type |
|---|---|
| instructor_id | INT (Primary Key) |
| first_name | VARCHAR(30) |
| last_name | VARCHAR(30) |
| email | VARCHAR(100) |
| dept_id | INT (Foreign Key) |

**Sample Instructors:**
- Vatsal Solanki
- Trapti Solanki
- Darshan Tank
- Shradhha Tank
- Rahul Patel
- Priya Shah
- Harsh Mehta
- Neha Joshi
- Yash Desai
- Karan Parmar

### 5. Enrollment Table

| Column Name | Data Type |
|---|---|
| enrollment_id | INT (Primary Key) |
| stud_id | INT (Foreign Key) |
| course_id | INT (Foreign Key) |
| enroll_date | DATE |

## 🔗 SQL Concepts Covered

1. Database Creation
2. Table Creation
3. Primary Key
4. Foreign Key
5. INSERT INTO
6. SELECT Statement
7. WHERE Clause
8. YEAR() Function
9. INNER JOIN
10. LEFT JOIN
11. GROUP BY
12. HAVING Clause
13. COUNT() Function
14. AVG() Function
15. Subqueries
16. IN Operator
17. CONCAT() Function
18. Window Function (COUNT OVER)
19. CASE Statement
20. DATE_SUB() Function

## ⚙️ How to Run

1. Install MySQL Server or MySQL Workbench.
2. Open MySQL Workbench.
3. Create a new SQL query tab.
4. Copy and paste the SQL code.
5. Execute the complete SQL script.
6. Use SELECT queries to view the table records.

## 🎯 Learning Objectives

- Understand database creation and management.
- Learn relationships between multiple tables.
- Practice SQL Joins and Subqueries.
- Understand aggregate functions.
- Learn Window Functions.
- Perform data retrieval and analysis.

## 👨‍💻 Author

**Vatsal Solanki**

- Project Name: University Database Management System
- Database: MySQL
- Purpose: SQL Practice and Learning

