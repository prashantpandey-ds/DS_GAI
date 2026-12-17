-- Select the database
USE company_db;

-- Display all employee records
SELECT * FROM employees;

-- Count total employees
SELECT COUNT(*) FROM employees;

-- Count unique departments
SELECT COUNT(DISTINCT department) FROM employees;

-- Calculate total salary
SELECT SUM(salary) FROM employees;

-- Calculate average salary
SELECT AVG(salary) FROM employees;

-- Find highest salary
SELECT MAX(salary) FROM employees;

-- Find lowest salary
SELECT MIN(salary) FROM employees;

-- Calculate standard deviation
SELECT STDDEV(salary) FROM employees;

-- Calculate variance
SELECT VARIANCE(salary) FROM employees;

-- Convert names to uppercase
SELECT UPPER(name) FROM employees;

-- Convert names to lowercase
SELECT LOWER(name) FROM employees;

-- Count characters in names
SELECT name, CHAR_LENGTH(name) FROM employees;

-- Combine name and department
SELECT CONCAT(name, ' - ', department)
FROM employees;

-- Extract first three characters
SELECT SUBSTRING(name, 1, 3) FROM employees;

-- Remove unnecessary spaces
SELECT TRIM('   Data Science   ');

-- Replace a string
SELECT REPLACE('Data Analyst', 'Analyst', 'Scientist');

-- Reverse a string
SELECT REVERSE('Python');

-- Extract first two characters
SELECT LEFT(name, 2) FROM employees;

-- Extract last two characters
SELECT RIGHT(name, 2) FROM employees;

-- Absolute value
SELECT ABS(-25);

-- Round average salary
SELECT ROUND(AVG(salary), 2) FROM employees;

-- Round upwards
SELECT CEIL(12.3);

-- Round downwards
SELECT FLOOR(12.9);

-- Calculate remainder
SELECT MOD(10, 3);

-- Calculate power
SELECT POWER(2, 3);

-- Calculate square root
SELECT SQRT(64);

-- Truncate decimal values
SELECT TRUNCATE(12.567, 2);

-- Generate a random number
SELECT RAND();

-- Display current date and time
SELECT NOW();

-- Display current date
SELECT CURDATE();

-- Display current time
SELECT CURTIME();

-- Extract year
SELECT YEAR(CURDATE());

-- Extract month
SELECT MONTH(CURDATE());

-- Extract day
SELECT DAY(CURDATE());

-- Display weekday name
SELECT DAYNAME(CURDATE());

-- Display month name
SELECT MONTHNAME(CURDATE());

-- Calculate difference between dates
SELECT DATEDIFF('2026-12-31', '2026-12-01');

-- Add 10 days
SELECT DATE_ADD(CURDATE(), INTERVAL 10 DAY);

-- Subtract 2 months
SELECT DATE_SUB(CURDATE(), INTERVAL 2 MONTH);

-- Format date
SELECT DATE_FORMAT(CURDATE(), '%d-%m-%Y');

-- Replace missing salary with zero
SELECT name, IFNULL(salary, 0) FROM employees;

-- Replace missing department
SELECT name, COALESCE(department, 'Unknown')
FROM employees;

-- Return the first non-NULL value
SELECT COALESCE(NULL, NULL, 100, 200);

-- Return NULL if both values are equal
SELECT NULLIF(100, 100);

-- Check whether a value is NULL
SELECT ISNULL(NULL);

-- Prevent division by zero
SELECT 100 / NULLIF(0, 0);

-- IF function
SELECT name, salary,
    IF(salary >= 45000, 'High Salary', 'Low Salary')
    AS salary_status
FROM employees;

-- CASE expression
SELECT name, salary,
    CASE
        WHEN salary >= 50000 THEN 'High'
        WHEN salary >= 40000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees;

-- Convert string to integer
SELECT CAST('123' AS SIGNED);

-- Convert integer to string
SELECT CAST(123 AS CHAR);

-- Convert string to date
SELECT CAST('2026-12-17' AS DATE);

-- Convert string to decimal
SELECT CAST('45000.50' AS DECIMAL(10,2));

-- Convert using CONVERT function
SELECT CONVERT('123', SIGNED);

-- Count employees in each department
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

-- Calculate department-wise total salary
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;

-- Calculate department-wise average salary
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- Department-wise salary summary
SELECT
    department,
    COUNT(*) AS employee_count,
    SUM(salary) AS total_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees
GROUP BY department;

-- Assign row numbers
SELECT name, salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;

-- Rank employees by salary
SELECT name, salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- Rank without gaps
SELECT name, salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- Display department-wise average salary
SELECT name, department, salary,
    AVG(salary) OVER (PARTITION BY department) AS dept_avg
FROM employees;

-- Calculate running total
SELECT employee_id, name, salary,
    SUM(salary) OVER (
        ORDER BY employee_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM employees;