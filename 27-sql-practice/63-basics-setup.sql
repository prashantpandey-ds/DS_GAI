-- Display the installed MySQL version
SELECT VERSION();

-- Display the current user
SELECT CURRENT_USER();

-- Display the current date and time
SELECT NOW();

-- Display all available databases
SHOW DATABASES;

-- Create a new database
CREATE DATABASE IF NOT EXISTS company_db;

-- Select the database
USE company_db;

-- Display the currently selected database
SELECT DATABASE();

-- Create an employee table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Display all tables
SHOW TABLES;

-- Display the structure of the table
DESC employees;

-- Insert employee records
INSERT INTO employees VALUES
(101, 'Rahul', 25, 'IT', 45000),
(102, 'Priya', 28, 'HR', 35000),
(103, 'Amit', 30, 'Finance', 55000),
(104, 'Neha', 26, 'IT', 50000),
(105, 'Rohit', 32, 'Sales', 40000);

-- Display all employee records
SELECT * FROM employees;

-- Display specific columns
SELECT name, salary FROM employees;

-- Display unique departments
SELECT DISTINCT department FROM employees;

-- Display the first three records by employee ID
SELECT * FROM employees
ORDER BY employee_id
LIMIT 3;

-- Delete the table
DROP TABLE IF EXISTS employees;

-- Delete the database
DROP DATABASE IF EXISTS company_db; 