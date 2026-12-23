DROP DATABASE IF EXISTS university_db;

CREATE DATABASE university_db;

USE university_db;

 CREATE TABLE student(
    stud_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(100) UNIQUE,
    birthdate DATE,
    enroll_date DATE
    );

CREATE TABLE department(
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL
    );

CREATE TABLE course(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(30),
    dept_id INT,
    credits INT,
    FOREIGN KEY (dept_id) REFERENCES department (dept_id)
    );

 CREATE TABLE instructor(
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department (dept_id)
    );

CREATE TABLE enrollment(
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    stud_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE,
    FOREIGN KEY (stud_id) REFERENCES student (stud_id),
    FOREIGN KEY (course_id) REFERENCES course (course_id)
    );

INSERT INTO department(dept_name) VALUES
('Computer Science'),
('Mathematics'),
('Information Technology'),
('Mechanical Engineering'),
('Civil Engineering'),
('Electronics'),
('Physics'),
('Chemistry'),
('Management'),
('Artificial Intelligence');

INSERT INTO student (first_name, last_name, email, birthdate, enroll_date)
VALUES
('Vatsal', 'Solanki', 'vatsal@gmail.com', '2003-05-12', '2020-06-15'),
('Trapti', 'Solanki', 'trapti@gmail.com', '2004-02-20', '2021-07-10'),
('Darshan', 'Tank', 'darshan@gmail.com', '2003-09-18', '2022-06-20'),
('Shradhha', 'Tank', 'shradhha@gmail.com', '2004-11-25', '2023-07-15'),
('Rahul', 'Patel', 'rahul@gmail.com', '2003-03-10', '2020-08-01'),
('Priya', 'Shah', 'priya@gmail.com', '2004-07-22', '2021-06-12'),
('Harsh', 'Mehta', 'harsh@gmail.com', '2003-12-05', '2022-08-10'),
('Neha', 'Joshi', 'neha@gmail.com', '2004-04-14', '2023-06-18'),
('Yash', 'Desai', 'yash@gmail.com', '2003-08-30', '2024-07-01'),
('Karan', 'Parmar', 'karan@gmail.com', '2004-01-16', '2025-06-10');

INSERT INTO course (course_name, dept_id, credits)
VALUES
('Introduction to SQL', 1, 4),
('Data Structures', 1, 5),
('Mathematics', 2, 4),
('Calculus', 2, 3),
('Python Programming', 1, 5),
('Web Development', 3, 4),
('Java Programming', 1, 5),
('Physics', 7, 3),
('Database Design', 1, 4),
('Machine Learning', 10, 5);

INSERT INTO instructor (first_name, last_name, email, dept_id)
VALUES
('Vatsal', 'Solanki', 'vatsal.i@gmail.com', 1),
('Trapti', 'Solanki', 'trapti.i@gmail.com', 1),
('Darshan', 'Tank', 'darshan.i@gmail.com', 2),
('Shradhha', 'Tank', 'shradhha.i@gmail.com', 3),
('Rahul', 'Patel', 'rahul.i@gmail.com', 1),
('Priya', 'Shah', 'priya.i@gmail.com', 2),
('Harsh', 'Mehta', 'harsh.i@gmail.com', 7),
('Neha', 'Joshi', 'neha.i@gmail.com', 3),
('Yash', 'Desai', 'yash.i@gmail.com', 10),
('Karan', 'Parmar', 'karan.i@gmail.com', 1);

INSERT INTO enrollment (stud_id, course_id, enroll_date)
VALUES
(1, 1, '2020-06-15'),
(1, 2, '2020-06-16'),
(2, 1, '2021-07-10'),
(3, 1, '2022-06-20'),
(4, 1, '2023-07-15'),
(5, 1, '2020-08-01'),
(6, 1, '2021-06-12'),
(7, 3, '2022-08-10'),
(8, 4, '2023-06-18'),
(9, 5, '2024-07-01');

SELECT * FROM department;

SELECT * FROM student;

SELECT * FROM course;

SELECT * FROM instructor;

SELECT * FROM enrollment;

SELECT * FROM student WHERE YEAR(enroll_date) > 2022;

SELECT c.course_name, d.dept_name FROM course c
INNER JOIN department d
ON c.dept_id = d.dept_id WHERE d.dept_name = 'Mathematics'
LIMIT 5;

SELECT c.course_name, COUNT(e.stud_id) AS total_students FROM course c
INNER JOIN enrollment e
ON c.course_id = e.course_id GROUP BY c.course_id, c.course_name
HAVING COUNT(e.stud_id) > 5;

SELECT e.stud_id FROM enrollment e
INNER JOIN course c
ON e.course_id = c.course_id
WHERE c.course_name IN ('Introduction to SQL', 'Data Structures')
GROUP BY e.stud_id
HAVING COUNT(DISTINCT c.course_name) = 2;

SELECT e.stud_id  FROM enrollment e
INNER JOIN course c
ON e.course_id = c.course_id
WHERE c.course_name IN ('Introduction to SQL', 'Data Structures');

SELECT AVG(credits) AS avg_credits
FROM course;

SELECT c.course_name, COUNT(e.stud_id) AS total_students
FROM course c
LEFT JOIN enrollment e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT e.stud_id, c.course_name
FROM enrollment e
INNER JOIN course c
ON e.course_id = c.course_id;

SELECT e.stud_id, c.course_name
FROM enrollment e
LEFT JOIN course c
ON e.course_id = c.course_id;

SELECT first_name, last_name
FROM student
WHERE stud_id IN (SELECT stud_id FROM enrollment WHERE course_id IN
    (SELECT course_id FROM enrollment GROUP BY course_id HAVING COUNT(stud_id) > 5)
);

SELECT stud_id, first_name, enroll_date, YEAR(enroll_date) AS enrollment_year
FROM student;

SELECT instructor_id, CONCAT(first_name, ' ', last_name) AS full_name
FROM instructor;

SELECT enrollment_id, stud_id, course_id, enroll_date, COUNT(*) OVER (ORDER BY enroll_date, enrollment_id) AS running_total
FROM enrollment;

SELECT stud_id, first_name, last_name, enroll_date,
       CASE
           WHEN enroll_date < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
           THEN 'Senior'
           ELSE 'Junior'
       END AS student_status
FROM student;