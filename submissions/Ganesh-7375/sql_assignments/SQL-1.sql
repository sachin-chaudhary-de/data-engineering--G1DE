
CREATE Database university;


CREATE TABLE university.departments(    dept_id integer PRIMARY KEY,    dept_name VARCHAR(100) NOT NULL UNIQUE,    building VARCHAR(50),    budget NUMERIC(12, 2) CHECK (budget >= 0) );


CREATE TABLE university.professors (    prof_id integer PRIMARY KEY,    first_name VARCHAR(50) NOT NULL,    last_name VARCHAR(50) NOT NULL,    email VARCHAR(100) UNIQUE NOT NULL,    hire_date DATE NOT NULL,    salary NUMERIC(10, 2),    dept_id INT REFERENCES university.departments(dept_id)  );


CREATE TABLE university.students (    student_id integer PRIMARY KEY,    first_name VARCHAR(50) NOT NULL,    last_name VARCHAR(50) NOT NULL,    email VARCHAR(100) UNIQUE NOT NULL,    enrollment_year INT NOT NULL,    major_dept_id INT REFERENCES university.departments(dept_id) );


CREATE TABLE university.courses (    course_id VARCHAR(10) PRIMARY KEY,    course_name VARCHAR(100) NOT NULL,    credits INT CHECK (credits BETWEEN 1 AND 5),    dept_id INT REFERENCES university.departments(dept_id) ,    prof_id INT REFERENCES university.professors(prof_id)  );


CREATE TABLE university.enrollments (    enrollment_id integer PRIMARY KEY,    student_id INT REFERENCES university.students(student_id),    course_id VARCHAR(10) REFERENCES university.courses(course_id) ,    semester VARCHAR(20) NOT NULL,    grade CHAR(2),    UNIQUE(student_id, course_id, semester) );


INSERT INTO university.departments (dept_id,dept_name, building, budget) VALUES (1,'Computer Science', 'Turing Hall', 850000.00), (2,'Mathematics', 'Euler Center', 500000.00), (3,'Physics', 'Newton Lab', 720000.00), (4,'Economics', 'Smith Building', 450000.00);

INSERT INTO university.professors (prof_id,first_name, last_name, email, hire_date, salary, dept_id) VALUES (101,'Alan', 'Grant', 'agrant@uni.edu', '2015-08-15', 95000.00, 1), (102,'Grace', 'Hopper', 'ghopper@uni.edu', '2012-01-10', 115000.00, 1), (103,'Isaac', 'Newton', 'inewton@uni.edu', '2018-09-01', 88000.00, 3), (104,'Adam', 'Smith', 'asmith@uni.edu', '2010-05-20', 102000.00, 4), (105,'Ada', 'Lovelace', 'alovelace@uni.edu', '2021-02-14', 82000.00, 2);




INSERT INTO university.students (student_id,first_name, last_name, email, enrollment_year, major_dept_id) VALUES (1,'Aarav', 'Sharma', 'aarav.s@student.uni.edu', 2023, 1), (2,'Priya', 'Patel', 'priya.p@student.uni.edu', 2022, 1), (3,'Rohan', 'Verma', 'rohan.v@student.uni.edu', 2024, 2), (4,'Ananya', 'Nair', 'ananya.n@student.uni.edu', 2023, 3), (5,'Vikram', 'Rao', 'vikram.r@student.uni.edu', 2022, 4), (6,'Meera', 'Iyer', 'meera.i@student.uni.edu', 2024, NULL);




INSERT INTO university.courses (course_id, course_name, credits, dept_id, prof_id) VALUES ('CS101', 'Intro to Programming', 4, 1, 1), ('CS202', 'Database Systems', 4, 1, 2), ('MATH101', 'Calculus I', 4, 2, 5), ('PHYS101', 'Classical Mechanics', 4, 3, 3), ('ECON101', 'Microeconomics', 3, 4, 4), ('CS305', 'Algorithms', 3, 1, 2);



INSERT INTO university.enrollments (enrollment_id,student_id, course_id, semester, grade) VALUES (501,1, 'CS101', 'Fall 2023', 'A'), (502,1, 'CS202', 'Spring 2024', 'B+'), (503,1, 'MATH101', 'Fall 2023', 'A-'), (504,2, 'CS101', 'Fall 2022', 'A'), (505,2, 'CS202', 'Spring 2023', 'A'), (506,2, 'CS305', 'Fall 2024', 'B'), (507,3, 'MATH101', 'Fall 2024', NULL), (508,3, 'CS101', 'Fall 2024', NULL), (509,4, 'PHYS101', 'Fall 2023', 'B+'), (510,4, 'MATH101', 'Fall 2023', 'B'), (511,5, 'ECON101', 'Fall 2022', 'A-');


-- 1) Retrieve the student_id, first_name, last_name, and enrollment_year of all students who enrolled in or after 2023, sorted alphabetically by their last name

select student_id,first_name,last_name,enrollment_year from university.students where enrollment_year > 2023 order by last_name;



--2)Find the course_id, course_name, and credits for all courses worth 4 credits that belong to Department ID 1.

select course_id,course_name, credits from university.courses where  credits=4 and dept_id = 1;


--3)List the first_name, last_name, and email of all students who have not declared a major yet (major_dept_id is empty)

select first_name,last_name,email from university.students where major_dept_id is null;



--4)Find all professors hired before January 1, 2016. Display their full name as a single column aliased as full_name, along with their hire_date and salary.

select first_name || ' ' || last_name as full_name, hire_date, salary from university.professors where hire_date < '2016-01-01';



--5)Count the total number of courses offered (alias as total_courses) and calculate the average number of credits rounded to 2 decimal places (alias as avg_credits).


select count(*) as total_courses, round(avg(credits), 2) as avg_credits from university.courses;



--6)Display each professor's first_name and last_name alongside their dept_name and the building they work in.


select p.first_name,p.last_name,d.dept_name,d.building from university.professors p join university.departments d on p.dept_id = d.dept_id;



--7)Find the total number of students majoring in each department (include departments with 0 students). Sort the result from highest to lowest student count.


select d.dept_name, COUNT(s.student_id) as student_count from university.departments d left join university.students s on d.dept_id = s.major_dept_id group by d.dept_name order by student_count DESC;


--8)List the first_name, last_name, course_name, and grade of all students enrolled in Database Systems (CS202).


select s.first_name,s.last_name,c.course_name,e.grade from university.enrollments e join university.students s on s.student_id=e.student_id join university.courses c on e.course_id=c.course_id where e.course_id="CS202";



--9)Find the average professor salary (rounded to 2 decimal places) per department, but only display departments where the average salary is strictly greater than 90,000.


select d.dept_name,round(avg(p.salary),2) as averagesalary from university.departments d join university.professors  p on d.dept_id=p.dept_id group by d.dept_name having avg(p.salary )>90000; 




--10)Find all students currently taking classes (where grade IS NULL). Display their full name (student_name), course_id, course_name, and semester.

select s.first_name||''||s.last_name as student_name,c.course_id,c.course_name,e.semester from university.enrollments e join university.students s on s.student_id=e.student_id join university.courses c on e.course_id=c.course_id where e.grade is null;



