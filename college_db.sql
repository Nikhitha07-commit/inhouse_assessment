-- Active: 1786077068896@@127.0.0.1@5432@college
CREATE DATABASE college_db;

Departments Table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Information Science'),
(3, 'Electronics'),
(4, 'Mechanical'); 

SELECT *FROM departments;