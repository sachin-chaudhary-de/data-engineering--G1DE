
-- CREATE DATABASE
CREATE DATABASE university;

USE university;


-- DROP TABLES
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS professors;
DROP TABLE IF EXISTS departments;


-- 1. CREATE DEPARTMENTS TABLE

CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100),
    building VARCHAR(50),
    budget DECIMAL(12,2)
);


-- 2. CREATE PROFESSORS TABLE

CREATE TABLE professors (
    prof_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


-- 3. CREATE STUDENTS TABLE

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    enrollment_year INT,
    major_dept_id INT,
    FOREIGN KEY (major_dept_id) REFERENCES departments(dept_id)
);


-- 4. CREATE COURSES TABLE

CREATE TABLE courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT,
    dept_id INT,
    prof_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (prof_id) REFERENCES professors(prof_id)
);


-- 5. CREATE ENROLLMENTS TABLE

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id VARCHAR(10),
    semester VARCHAR(20),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


-- INSERT DEPARTMENTS

INSERT INTO departments (dept_name, building, budget)
VALUES
('Computer Science', 'Turing Hall', 850000),
('Mathematics', 'Euler Center', 500000),
('Physics', 'Newton Lab', 720000),
('Economics', 'Smith Building', 450000);


-- INSERT PROFESSORS

INSERT INTO professors
(first_name, last_name, email, hire_date, salary, dept_id)
VALUES
('Alan', 'Grant', 'agrant@uni.edu', '2015-08-15', 95000, 1),
('Grace', 'Hopper', 'ghopper@uni.edu', '2012-01-10', 115000, 1),
('Isaac', 'Newton', 'inewton@uni.edu', '2018-09-01', 88000, 3),
('Adam', 'Smith', 'asmith@uni.edu', '2010-05-20', 102000, 4),
('Ada', 'Lovelace', 'alovelace@uni.edu', '2021-02-14', 82000, 2);


-- INSERT STUDENTS

INSERT INTO students
(first_name, last_name, email, enrollment_year, major_dept_id)
VALUES
('Aarav', 'Sharma', 'aarav.s@student.uni.edu', 2023, 1),
('Priya', 'Patel', 'priya.p@student.uni.edu', 2022, 1),
('Rohan', 'Verma', 'rohan.v@student.uni.edu', 2024, 2),
('Ananya', 'Nair', 'ananya.n@student.uni.edu', 2023, 3),
('Vikram', 'Rao', 'vikram.r@student.uni.edu', 2022, 4),
('Meera', 'Iyer', 'meera.i@student.uni.edu', 2024, NULL);


-- INSERT COURSES

INSERT INTO courses
(course_id, course_name, credits, dept_id, prof_id)
VALUES
('CS101', 'Intro to Programming', 4, 1, 1),
('CS202', 'Database Systems', 4, 1, 2),
('MATH101', 'Calculus I', 4, 2, 5),
('PHYS101', 'Classical Mechanics', 4, 3, 3),
('ECON101', 'Microeconomics', 3, 4, 4),
('CS305', 'Algorithms', 3, 1, 2);


-- INSERT ENROLLMENTS

INSERT INTO enrollments
(student_id, course_id, semester, grade)
VALUES
(1, 'CS101', 'Fall 2023', 'A'),
(1, 'CS202', 'Spring 2024', 'B+'),
(1, 'MATH101', 'Fall 2023', 'A-'),
(2, 'CS101', 'Fall 2022', 'A'),
(2, 'CS202', 'Spring 2023', 'A'),
(2, 'CS305', 'Fall 2024', 'B'),
(3, 'MATH101', 'Fall 2024', NULL),
(3, 'CS101', 'Fall 2024', NULL),
(4, 'PHYS101', 'Fall 2023', 'B+'),
(4, 'MATH101', 'Fall 2023', 'B'),
(5, 'ECON101', 'Fall 2022', 'A-');


-- Q1. RECENT ENROLLMENTS

SELECT student_id, first_name, last_name, enrollment_year
FROM students
WHERE enrollment_year >= 2023
ORDER BY last_name;


-- Q2. FILTERING COURSES

SELECT course_id, course_name, credits
FROM courses
WHERE credits = 4 AND dept_id = 1;


-- Q3. UNDECLARED MAJORS

SELECT first_name, last_name, email
FROM students
WHERE major_dept_id IS NULL;


-- Q4. SENIOR FACULTY

SELECT CONCAT(first_name, ' ', last_name) AS full_name,
hire_date, salary
FROM professors
WHERE hire_date < '2016-01-01';


-- Q5. COURSE SUMMARY

SELECT COUNT(*) AS total_courses,
ROUND(AVG(credits), 2) AS avg_credits
FROM courses;


-- Q6. PROFESSOR DEPARTMENT DETAILS

SELECT p.first_name, p.last_name, d.dept_name, d.building
FROM professors p
JOIN departments d
ON p.dept_id = d.dept_id;


-- Q7. STUDENT COUNT PER DEPARTMENT

SELECT d.dept_name, COUNT(s.student_id) AS student_count
FROM departments d
LEFT JOIN students s
ON d.dept_id = s.major_dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY student_count DESC;


-- Q8. STUDENTS ENROLLED IN DATABASE SYSTEMS

SELECT s.first_name, s.last_name, c.course_name, e.grade
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE c.course_id = 'CS202';


-- Q9. HIGH-EARNING DEPARTMENTS

SELECT d.dept_name, ROUND(AVG(p.salary), 2) AS avg_salary
FROM departments d
JOIN professors p
ON d.dept_id = p.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING AVG(p.salary) > 90000;


-- Q10. ONGOING COURSE ENROLLMENTS

SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
c.course_id, c.course_name, e.semester
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE e.grade IS NULL;

