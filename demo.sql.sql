CREATE TABLE course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    department_id INT,
    credits INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);  

INSERT INTO course VALUES
(101, 'Computer Science Engineering', 1, 4),
(102, 'Information Science Engineering', 2, 4),
(103, 'Electronics Engineering', 3, 4),
(104, 'Mechanical Engineering', 4, 4);

SELECT *FROM course;


CREATE TABLE student(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    department_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
); 

INSERT INTO student VALUES
(400, 'Nikhitha', 19, 'Female', 1, 101, 88),
(401, 'Rahul', 20, 'Male', 1, 101, 76),
(402, 'Ananya', 19, 'Female', 2, 102, 91),
(403, 'Kiran', 20, 'Male', 2, 102, 68),
(404, 'Sneha', 19, 'Female', 3, 103, 84),
(405, 'Arjun', 21, 'Male', 3, 103, 72),
(406, 'Pooja', 20, 'Female', 4, 104, 79),
(407, 'Rohan', 21, 'Male', 4, 104, 65),
(408, 'Aishwarya', 19, 'Female', 1, 101, 95),
(409, 'Vivek', 20, 'Male', 2, 102, 82);

Select *FROM student; 

SELECT student_name, marks FROM student; 

SELECT *FROM student WHERE marks > 80; 

SELECT *FROM student WHERE course_id=101;

SELECT *FROM student ORDER BY marks; 

SELECT COUNT(*) AS total_students FROM student;

SELECT AVG(marks) AS average_marks FROM student;

SELECT MAX(marks) AS highest_marks FROM student; 

SELECT MIN(marks) AS lowest_marks FROM student; 

SELECT SUM(marks) AS total_marks FROM student;

SELECT SUM(marks) AS total_marks FROM student; 

SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;


SELECT department_id, AVG(marks) AS average_marks
FROM student
GROUP BY department_id;


SELECT department_id, MAX(marks) AS highest_marks
FROM student
GROUP BY department_id;


SELECT department_id, SUM(marks) AS total_marks
FROM student
GROUP BY department_id; 


SELECT 
    student.student_name,
    departments.department_name,
    student.marks
FROM student
JOIN departments
ON student.department_id = departments.department_id;

-- Display student name with course name
SELECT
    student.student_name,
    courses.course_name,
    student.marks
FROM student
JOIN courses
ON student.course_id = courses.course_id;





