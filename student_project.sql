==========================================
-- Student Management System
-- Created by: Palak Sacher
-- Database: MySQL
==========================================


Create Database:
CREATE DATABASE StudentDB;
USE StudentDB;

Create Departments Table:

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

Create Students Table:

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

Create Courses Table:

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

Create Enrollments Table:

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

Insert Sample Data:

INSERT INTO departments
VALUES
(1,'Computer Science'),
(2,'Mechanical'),
(3,'Electronics');

INSERT INTO students
VALUES
(101,'Palak',20,1),
(102,'Rahul',21,2),
(103,'Neha',19,1),
(104,'Aman',22,3),
(105,'Riya',20,1);

INSERT INTO courses
VALUES
(201,'Database Management',1),
(202,'Thermodynamics',2),
(203,'Digital Electronics',3),
(204,'Data Structures',1);

INSERT INTO enrollments
VALUES
(1,101,201,'Semester 3'),
(2,101,204,'Semester 3'),
(3,102,202,'Semester 3'),
(4,103,201,'Semester 3'),
(5,104,203,'Semester 3'),
(6,105,204,'Semester 3');

Display Data
SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

INNER JOIN:
SELECT students.student_name,
       departments.department_name
FROM students
INNER JOIN departments
ON students.department_id = departments.department_id;

Students with Courses:
SELECT students.student_name,
       courses.course_name,
       enrollments.semester
FROM enrollments
INNER JOIN students
ON enrollments.student_id = students.student_id
INNER JOIN courses
ON enrollments.course_id = courses.course_id;

GROUP BY:
SELECT departments.department_name,
       COUNT(*) AS total_students
FROM students
INNER JOIN departments
ON students.department_id = departments.department_id
GROUP BY departments.department_name;

Average Age:
SELECT departments.department_name,
       AVG(students.age) AS average_age
FROM students
INNER JOIN departments
ON students.department_id = departments.department_id
GROUP BY departments.department_name;

HAVING:
SELECT departments.department_name,
       COUNT(*) AS total_students
FROM students
INNER JOIN departments
ON students.department_id = departments.department_id
GROUP BY departments.department_name
HAVING COUNT(*) > 1;

View:
CREATE VIEW computer_science_students AS
SELECT *
FROM students
WHERE department_id = 1;

SELECT * FROM computer_science_students;