
CREATE DATABASE University;
USE University;

CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(50),
    budget DECIMAL(12,2) CHECK (budget >= 0)
);
SHOW TABLES;

CREATE TABLE students (    
    student_id SERIAL PRIMARY KEY,    
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,    
    email VARCHAR(100) UNIQUE NOT NULL,    
    enrollment_year INT NOT NULL,    
    major_dept_id INT REFERENCES departments(dept_id) ON DELETE SET NULL 
);


CREATE TABLE courses (    
    course_id VARCHAR(10) PRIMARY KEY,    
    course_name VARCHAR(100) NOT NULL,    
    credits INT CHECK (credits BETWEEN 1 AND 5),    
    dept_id INT REFERENCES departments(dept_id) ON DELETE CASCADE,    
    prof_id INT REFERENCES professors(prof_id) ON DELETE SET NULL 
);

CREATE TABLE enrollments (    
    enrollment_id SERIAL PRIMARY KEY,    
    student_id INT REFERENCES students(student_id) ON DELETE CASCADE,    
    course_id VARCHAR(10) REFERENCES courses(course_id) ON DELETE CASCADE,    
    semester VARCHAR(20) NOT NULL,    
    grade CHAR(2),    
    UNIQUE(student_id, course_id, semester) 
);

CREATE TABLE professors (    
    prof_id SERIAL PRIMARY KEY,    
    first_name VARCHAR(50) NOT NULL,    
    last_name VARCHAR(50) NOT NULL,    
    email VARCHAR(100) UNIQUE NOT NULL,    
    hire_date DATE NOT NULL,    
    salary NUMERIC(10, 2),    
    dept_id INT REFERENCES departments(dept_id) ON DELETE SET NULL
);

INSERT INTO departments (dept_name, building, budget) VALUES 
('Computer Science', 'Turing Hall', 850000.00), 
('Mathematics', 'Euler Center', 500000.00), 
('Physics', 'Newton Lab', 720000.00), 
('Economics', 'Smith Building', 450000.00);

INSERT INTO professors (first_name, last_name, email, hire_date, salary, dept_id) VALUES 
('Alan', 'Grant', 'agrant@uni.edu', '2015-08-15', 95000.00, 1), 
('Grace', 'Hopper', 'ghopper@uni.edu', '2012-01-10', 115000.00, 1), 
('Isaac', 'Newton', 'inewton@uni.edu', '2018-09-01', 88000.00, 3), 
('Adam', 'Smith', 'asmith@uni.edu', '2010-05-20', 102000.00, 4), 
('Ada', 'Lovelace', 'alovelace@uni.edu', '2021-02-14', 82000.00, 2);

INSERT INTO students (first_name, last_name, email, enrollment_year, major_dept_id) VALUES 
('Aarav', 'Sharma', 'aarav.s@student.uni.edu', 2023, 1), 
('Priya', 'Patel', 'priya.p@student.uni.edu', 2022, 1), 
('Rohan', 'Verma', 'rohan.v@student.uni.edu', 2024, 2), 
('Ananya', 'Nair', 'ananya.n@student.uni.edu', 2023, 3), 
('Vikram', 'Rao', 'vikram.r@student.uni.edu', 2022, 4), 
('Meera', 'Iyer', 'meera.i@student.uni.edu', 2024, NULL);

INSERT INTO courses (course_id, course_name, credits, dept_id, prof_id) VALUES 
('CS101', 'Intro to Programming', 4, 1, 1), 
('CS202', 'Database Systems', 4, 1, 2), 
('MATH101', 'Calculus I', 4, 2, 5), 
('PHYS101', 'Classical Mechanics', 4, 3, 3), 
('ECON101', 'Microeconomics', 3, 4, 4), 
('CS305', 'Algorithms', 3, 1, 2);

INSERT INTO enrollments (student_id, course_id, semester, grade) VALUES 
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

SELECT student_id, first_name, last_name, enrollment_year 
FROM students WHERE enrollment_year >= 2023 ORDER BY last_name ASC;

SELECT course_id, course_name, credits 
FROM courses WHERE credits = 4 AND dept_id = 1;

SELECT first_name, last_name, email 
FROM students WHERE major_dept_id IS NULL;

SELECT first_name || ' ' || last_name AS full_name, hire_date, salary 
FROM professors WHERE hire_date < '2016-01-01';

SELECT COUNT(*) AS total_courses, ROUND(AVG(credits), 2) AS avg_credits 
FROM courses;

SELECT p.first_name, p.last_name, d.dept_name, d.building 
FROM professors p INNER JOIN departments d ON p.dept_id = d.dept_id;

SELECT d.dept_name, COUNT(s.student_id) AS student_count 
FROM departments d LEFT JOIN students s ON d.dept_id = s.major_dept_id 
GROUP BY d.dept_name ORDER BY student_count DESC;

SELECT s.first_name, s.last_name, c.course_name, e.grade 
FROM students s JOIN enrollments e ON s.student_id = e.student_id JOIN courses c ON e.course_id = c.course_id 
WHERE c.course_id = 'CS202';

SELECT d.dept_name, ROUND(AVG(p.salary), 2) AS avg_salary 
FROM departments d JOIN professors p ON d.dept_id = p.dept_id 
GROUP BY d.dept_name HAVING AVG(p.salary) > 90000;

SELECT s.first_name || ' ' || s.last_name AS student_name, c.course_id, c.course_name, e.semester 
FROM enrollments e JOIN students s ON e.student_id = s.student_id JOIN courses c ON e.course_id = c.course_id 
WHERE e.grade IS NULL;