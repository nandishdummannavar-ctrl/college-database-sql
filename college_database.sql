-- DAY 3 SQL HOMEWORK
-- COLLEGE DATABASE DESIGN

-- Remove old tables if they already exist
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;

-- 1. CREATE DEPARTMENTS TABLE

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- 2. CREATE COURSES TABLE

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INTEGER,
    credits INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 3. CREATE STUDENTS TABLE

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INTEGER,
    gender VARCHAR(10),
    department_id INTEGER,
    course_id INTEGER,
    marks DECIMAL(5,2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 4. INSERT DEPARTMENTS

INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Electronics'),
(4, 'Mechanical');

-- 5. INSERT COURSES

INSERT INTO courses VALUES
(101, 'BCA', 1, 4),
(102, 'BSc Computer Science', 1, 4),
(103, 'BSc Information Technology', 2, 4),
(104, 'BE Electronics', 3, 4),
(105, 'BE Mechanical', 4, 4);

-- 6. INSERT 10 STUDENTS

INSERT INTO students VALUES
(1, 'Rahul', 20, 'Male', 1, 101, 85),
(2, 'Priya', 21, 'Female', 1, 102, 92),
(3, 'Arun', 20, 'Male', 2, 103, 78),
(4, 'Sneha', 19, 'Female', 2, 103, 88),
(5, 'Kiran', 21, 'Male', 3, 104, 74),
(6, 'Anjali', 20, 'Female', 3, 104, 95),
(7, 'Vijay', 22, 'Male', 4, 105, 69),
(8, 'Pooja', 21, 'Female', 1, 101, 81),
(9, 'Manoj', 20, 'Male', 2, 103, 76),
(10, 'Divya', 19, 'Female', 4, 105, 90);

-- 7. BASIC QUERY

SELECT * FROM students;
-- AGGREGATE FUNCTIONS

SELECT COUNT(*) AS total_students
FROM students;

SELECT AVG(marks) AS average_marks
FROM students;

SELECT MAX(marks) AS highest_marks
FROM students;

SELECT MIN(marks) AS lowest_marks
FROM students;

SELECT SUM(marks) AS total_marks
FROM students;
SELECT
    department_id,
    COUNT(*) AS total_students,
    AVG(marks) AS average_marks
FROM students
GROUP BY department_id;