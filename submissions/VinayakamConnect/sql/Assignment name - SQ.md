 sudo mariadb
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 9
Server version: 11.8.6-MariaDB-6 from Debian -- Please help get to 10k stars at https://github.com/MariaDB/Server

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> CREATE DATABASE university;
Query OK, 1 row affected (0.001 sec)

MariaDB [(none)]> USE university;
Database changed
MariaDB [university]> SELECT DATABASE();
+------------+
| DATABASE() |
+------------+
| university |
+------------+
1 row in set (0.000 sec)

MariaDB [university]> - 1. Departments Table CREATE TABLE departments (    dept_id SERIAL PRIMARY KEY,    dept_name VARCHAR(100) NOT NULL UNIQUE,    building VARCHAR(50),    budget NUMERIC(12, 2) CHECK (budget >= 0) );-- 2. Professors Table CREATE TABLE professors (    prof_id SERIAL PRIMARY KEY,    first_name VARCHAR(50) NOT NULL,    last_name VARCHAR(50) NOT NULL,    email VARCHAR(100) UNIQUE NOT NULL,    hire_date DATE NOT NULL,    salary NUMERIC(10, 2),    dept_id INT REFERENCES departments(dept_id) ON DELETE SET NULL );-- 3. Students Table CREATE TABLE students (    student_id SERIAL PRIMARY KEY,    first_name VARCHAR(50) NOT NULL,    last_name VARCHAR(50) NOT NULL,    email VARCHAR(100) UNIQUE NOT NULL,    enrollment_year INT NOT NULL,    major_dept_id INT REFERENCES departments(dept_id) ON DELETE SET NULL );-- 4. Courses Table CREATE TABLE courses (    course_id VARCHAR(10) PRIMARY KEY,    course_name VARCHAR(100) NOT NULL,    credits INT CHECK (credits BETWEEN 1 AND 5),    dept_id INT REFERENCES departments(dept_id) ON DELETE CASCADE,    prof_id INT REFERENCES professors(prof_id) ON DELETE SET NULL );-- 5. Enrollments Table CREATE TABLE enrollments (    enrollment_id SERIAL PRIMARY KEY,    student_id INT REFERENCES students(student_id) ON DELETE CASCADE,    course_id VARCHAR(10) REFERENCES courses(course_id) ON DELETE CASCADE,    semester VARCHAR(20) NOT NULL,    grade CHAR(2),    UNIQUE(student_id, course_id, semester) );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near '- 1. Departments Table CREATE TABLE departments (    dept_id SERIAL PRIMARY K...' at line 1
MariaDB [university]> CREATE TABLE departments (
    ->     dept_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     dept_name VARCHAR(100) NOT NULL UNIQUE,
    ->     building VARCHAR(50),
    ->     budget DECIMAL(12,2) CHECK (budget >= 0)
    -> );
Query OK, 0 rows affected (0.247 sec)

MariaDB [university]> CREATE TABLE professors (
    ->     prof_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     first_name VARCHAR(50) NOT NULL,
    ->     last_name VARCHAR(50) NOT NULL,
    ->     email VARCHAR(100) UNIQUE NOT NULL,
    ->     hire_date DATE NOT NULL,
    ->     salary DECIMAL(10,2),
    ->     dept_id INT,
    ->     FOREIGN KEY (dept_id)
    ->         REFERENCES departments(dept_id)
    ->         ON DELETE SET NULL
    -> );
Query OK, 0 rows affected (0.208 sec)

MariaDB [university]> CREATE TABLE students (
    ->     student_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     first_name VARCHAR(50) NOT NULL,
    ->     last_name VARCHAR(50) NOT NULL,
    ->     email VARCHAR(100) UNIQUE NOT NULL,
    ->     enrollment_year INT NOT NULL,
    ->     major_dept_id INT,
    ->     FOREIGN KEY (major_dept_id)
    ->         REFERENCES departments(dept_id)
    ->         ON DELETE SET NULL
    -> );
Query OK, 0 rows affected (0.247 sec)

MariaDB [university]> CREATE TABLE courses (
    ->     course_id VARCHAR(10) PRIMARY KEY,
    ->     course_name VARCHAR(100) NOT NULL,
    ->     credits INT CHECK (credits BETWEEN 1 AND 5),
    ->     dept_id INT,
    ->     prof_id INT,
    ->     FOREIGN KEY (dept_id)
    ->         REFERENCES departments(dept_id)
    ->         ON DELETE CASCADE,
    ->     FOREIGN KEY (prof_id)
    ->         REFERENCES professors(prof_id)
    ->         ON DELETE SET NULL
    -> );
Query OK, 0 rows affected (0.208 sec)

MariaDB [university]> CREATE TABLE enrollments (
    ->     enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     student_id INT,
    ->     course_id VARCHAR(10),
    ->     semester VARCHAR(20) NOT NULL,
    ->     grade CHAR(2),
    ->     FOREIGN KEY (student_id)
    ->         REFERENCES students(student_id)
    ->         ON DELETE CASCADE,
    ->     FOREIGN KEY (course_id)
    ->         REFERENCES courses(course_id)
    ->         ON DELETE CASCADE,
    ->     UNIQUE(student_id, course_id, semester)
    -> );
Query OK, 0 rows affected (0.250 sec)

MariaDB [university]> CREATE TABLE enrollments (
    ->     enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     student_id INT,
    ->     course_id VARCHAR(10),
    ->     semester VARCHAR(20) NOT NULL,
    ->     grade CHAR(2),
    ->     FOREIGN KEY (student_id)
    ->         REFERENCES students(student_id)
    ->         ON DELETE CASCADE,
    ->     FOREIGN KEY (course_id)
    ->         REFERENCES courses(course_id)
    ->         ON DELETE CASCADE,
    ->     UNIQUE(student_id, course_id, semester)
    -> );
ERROR 1050 (42S01): Table 'enrollments' already exists
MariaDB [university]> SHOW TABLES;
+----------------------+
| Tables_in_university |
+----------------------+
| courses              |
| departments          |
| enrollments          |
| professors           |
| students             |
+----------------------+
5 rows in set (0.000 sec)

MariaDB [university]> INSERT INTO departments (dept_name, building, budget) VALUES ('Computer Science', 'Turing Hall', 850000.00), ('Mathematics', 'Euler Center', 500000.00), ('Physics', 'Newton Lab', 720000.00), ('Economics', 'Smith Building', 450000.00); INSERT INTO professors (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alan', 'Grant', 'agrant@uni.edu', '2015-08-15', 95000.00, 1), ('Grace', 'Hopper', 'ghopper@uni.edu', '2012-01-10', 115000.00, 1), ('Isaac', 'Newton', 'inewton@uni.edu', '2018-09-01', 88000.00, 3), ('Adam', 'Smith', 'asmith@uni.edu', '2010-05-20', 102000.00, 4), ('Ada', 'Lovelace', 'alovelace@uni.edu', '2021-02-14', 82000.00, 2); INSERT INTO students (first_name, last_name, email, enrollment_year, major_dept_id) VALUES ('Aarav', 'Sharma', 'aarav.s@student.uni.edu', 2023, 1), ('Priya', 'Patel', 'priya.p@student.uni.edu', 2022, 1), ('Rohan', 'Verma', 'rohan.v@student.uni.edu', 2024, 2), ('Ananya', 'Nair', 'ananya.n@student.uni.edu', 2023, 3), ('Vikram', 'Rao', 'vikram.r@student.uni.edu', 2022, 4), ('Meera', 'Iyer', 'meera.i@student.uni.edu', 2024, NULL); INSERT INTO courses (course_id, course_name, credits, dept_id, prof_id) VALUES ('CS101', 'Intro to Programming', 4, 1, 1), ('CS202', 'Database Systems', 4, 1, 2), ('MATH101', 'Calculus I', 4, 2, 5), ('PHYS101', 'Classical Mechanics', 4, 3, 3), ('ECON101', 'Microeconomics', 3, 4, 4), ('CS305', 'Algorithms', 3, 1, 2); INSERT INTO enrollments (student_id, course_id, semester, grade) VALUES (1, 'CS101', 'Fall 2023', 'A'), (1, 'CS202', 'Spring 2024', 'B+'), (1, 'MATH101', 'Fall 2023', 'A-'), (2, 'CS101', 'Fall 2022', 'A'), (2, 'CS202', 'Spring 2023', 'A'), (2, 'CS305', 'Fall 2024', 'B'), (3, 'MATH101', 'Fall 2024', NULL), (3, 'CS101', 'Fall 2024', NULL), (4, 'PHYS101', 'Fall 2023', 'B+'), (4, 'MATH101', 'Fall 2023', 'B'), (5, 'ECON101', 'Fall 2022', 'A-');
Query OK, 4 rows affected (0.030 sec)
Records: 4  Duplicates: 0  Warnings: 0

Query OK, 5 rows affected (0.093 sec)
Records: 5  Duplicates: 0  Warnings: 0

Query OK, 6 rows affected (0.009 sec)
Records: 6  Duplicates: 0  Warnings: 0

Query OK, 6 rows affected (0.049 sec)
Records: 6  Duplicates: 0  Warnings: 0

Query OK, 11 rows affected (0.049 sec)
Records: 11  Duplicates: 0  Warnings: 0

MariaDB [university]> SELECT
    ->     student_id,
    ->     first_name,
    ->     last_name,
    ->     enrollment_year
    -> FROM students
    -> WHERE enrollment_year >= 2023
    -> ORDER BY last_name ASC;
+------------+------------+-----------+-----------------+
| student_id | first_name | last_name | enrollment_year |
+------------+------------+-----------+-----------------+
|          6 | Meera      | Iyer      |            2024 |
|          4 | Ananya     | Nair      |            2023 |
|          1 | Aarav      | Sharma    |            2023 |
|          3 | Rohan      | Verma     |            2024 |
+------------+------------+-----------+-----------------+
4 rows in set (0.001 sec)

MariaDB [university]> ^?SELECT course_id, course_name, credits FROM courses WHERE credits = 4 AND dept_id = 1;^C
MariaDB [university]> SELECT course_id, course_name, credits FROM courses WHERE credits = 4 AND dept_id = 1;
+-----------+----------------------+---------+
| course_id | course_name          | credits |
+-----------+----------------------+---------+
| CS101     | Intro to Programming |       4 |
| CS202     | Database Systems     |       4 |
+-----------+----------------------+---------+
2 rows in set (0.001 sec)

MariaDB [university]> SELECT first_name, last_name, email FROM students WHERE major_dept_id IS NULL;
+------------+-----------+-------------------------+
| first_name | last_name | email                   |
+------------+-----------+-------------------------+
| Meera      | Iyer      | meera.i@student.uni.edu |
+------------+-----------+-------------------------+
1 row in set (0.001 sec)

MariaDB [university]> SELECT first_name || ' ' || last_name AS full_name, hire_date, salary FROM professors WHERE hire_date < '2016-01-01';
+-----------+------------+-----------+
| full_name | hire_date  | salary    |
+-----------+------------+-----------+
|         0 | 2015-08-15 |  95000.00 |
|         0 | 2012-01-10 | 115000.00 |
|         0 | 2010-05-20 | 102000.00 |
+-----------+------------+-----------+
3 rows in set, 9 warnings (0.001 sec)

MariaDB [university]> SELECT COUNT(*) AS total_courses, ROUND(AVG(credits), 2) AS avg_credits FROM courses;
+---------------+-------------+
| total_courses | avg_credits |
+---------------+-------------+
|             6 |        3.67 |
+---------------+-------------+
1 row in set (0.001 sec)

MariaDB [university]> SELECT p.first_name, p.last_name, d.dept_name, d.building FROM professors p INNER JOIN departments d ON p.dept_id = d.dept_id; 
+------------+-----------+------------------+----------------+
| first_name | last_name | dept_name        | building       |
+------------+-----------+------------------+----------------+
| Alan       | Grant     | Computer Science | Turing Hall    |
| Grace      | Hopper    | Computer Science | Turing Hall    |
| Isaac      | Newton    | Physics          | Newton Lab     |
| Adam       | Smith     | Economics        | Smith Building |
| Ada        | Lovelace  | Mathematics      | Euler Center   |
+------------+-----------+------------------+----------------+
5 rows in set (0.001 sec)

MariaDB [university]> SELECT d.dept_name, COUNT(s.student_id) AS student_count FROM departments d LEFT JOIN students s ON d.dept_id = s.major_dept_id GROUP BY d.dept_name ORDER BY student_count DESC;
+------------------+---------------+
| dept_name        | student_count |
+------------------+---------------+
| Computer Science |             2 |
| Economics        |             1 |
| Physics          |             1 |
| Mathematics      |             1 |
+------------------+---------------+
4 rows in set (0.001 sec)

MariaDB [university]> SELECT s.first_name, s.last_name, c.course_name, e.grade FROM students s JOIN enrollments e ON s.student_id = e.student_id JOIN courses c ON e.course_id = c.course_id WHERE c.course_id = 'CS202';
+------------+-----------+------------------+-------+
| first_name | last_name | course_name      | grade |
+------------+-----------+------------------+-------+
| Aarav      | Sharma    | Database Systems | B+    |
| Priya      | Patel     | Database Systems | A     |
+------------+-----------+------------------+-------+
2 rows in set (0.001 sec)

MariaDB [university]> SELECT d.dept_name, ROUND(AVG(p.salary), 2) AS avg_salary FROM departments d JOIN professors p ON d.dept_id = p.dept_id GROUP BY d.dept_name HAVING AVG(p.salary) > 90000;
+------------------+------------+
| dept_name        | avg_salary |
+------------------+------------+
| Computer Science |  105000.00 |
| Economics        |  102000.00 |
+------------------+------------+
2 rows in set (0.001 sec)

MariaDB [university]> SELECT s.first_name || ' ' || s.last_name AS student_name, c.course_id, c.course_name, e.semester FROM enrollments e JOIN students s ON e.student_id = s.student_id JOIN courses c ON e.course_id = c.course_id WHERE e.grade IS NULL;
+--------------+-----------+----------------------+-----------+
| student_name | course_id | course_name          | semester  |
+--------------+-----------+----------------------+-----------+
|            0 | CS101     | Intro to Programming | Fall 2024 |
|            0 | MATH101   | Calculus I           | Fall 2024 |
+--------------+-----------+----------------------+-----------+
2 rows in set, 6 warnings (0.001 sec)

MariaDB [university]> q
    -> q
    -> q
    -> exit
    -> 
    -> 
    -> 
    -> ^C
MariaDB [university]> 
MariaDB [university]> ^C
MariaDB [university]> ^C
MariaDB [university]> ^C
MariaDB [university]> 
MariaDB [university]> ^C
MariaDB [university]> ^C
MariaDB [university]> 
MariaDB [university]> exit
Bye