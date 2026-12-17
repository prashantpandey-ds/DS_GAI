-- Select the database
USE company_db;

-- Display all records
SELECT * FROM employees;

-- Calculate salary after increment
SELECT name, salary, salary + 5000 AS new_salary
FROM employees;

-- Calculate salary after deduction
SELECT name, salary - 2000 AS deducted_salary
FROM employees;

-- Calculate annual salary
SELECT name, salary * 12 AS annual_salary
FROM employees;

-- Calculate daily salary (assuming 30 days)
SELECT name, salary / 30 AS daily_salary
FROM employees;

-- Calculate remainder
SELECT 10 % 3;

-- Integer division
SELECT 10 DIV 3;

-- Employees earning exactly 45000
SELECT * FROM employees WHERE salary = 45000;

-- Employees not belonging to IT
SELECT * FROM employees WHERE department != 'IT';

-- Employees earning more than 40000
SELECT * FROM employees WHERE salary > 40000;

-- Employees younger than 30
SELECT * FROM employees WHERE age < 30;

-- Employees earning at least 45000
SELECT * FROM employees WHERE salary >= 45000;

-- Employees aged 28 or below
SELECT * FROM employees WHERE age <= 28;

-- Employees from IT earning more than 40000
SELECT * FROM employees
WHERE department = 'IT' AND salary > 40000;

-- Employees from IT or HR
SELECT * FROM employees
WHERE department = 'IT' OR department = 'HR';

-- Employees not belonging to IT
SELECT * FROM employees
WHERE NOT department = 'IT';

-- Employees satisfying exactly one condition
SELECT * FROM employees
WHERE (department = 'IT') XOR (salary > 45000);

-- Employees earning between 35000 and 50000
SELECT * FROM employees
WHERE salary BETWEEN 35000 AND 50000;

-- Employees belonging to selected departments
SELECT * FROM employees
WHERE department IN ('IT', 'HR', 'Finance');

-- Exclude selected departments
SELECT * FROM employees
WHERE department NOT IN ('IT', 'HR');

-- Employees whose names start with R
SELECT * FROM employees
WHERE name LIKE 'R%';

-- Employees whose names end with a
SELECT * FROM employees
WHERE name LIKE '%a';

-- Employees with missing salary
SELECT * FROM employees
WHERE salary IS NULL;

-- Employees with available salary
SELECT * FROM employees
WHERE salary IS NOT NULL;

-- Names containing the letter a
SELECT * FROM employees WHERE name LIKE '%a%';

-- Names having a as the second character
SELECT * FROM employees WHERE name LIKE '_a%';

-- Names containing exactly five characters
SELECT * FROM employees WHERE name LIKE '_____';

-- Bitwise AND
SELECT 5 & 3;

-- Bitwise OR
SELECT 5 | 3;

-- Bitwise XOR
SELECT 5 ^ 3;

-- Left shift
SELECT 5 << 1;

-- Right shift
SELECT 5 >> 1;

-- Multiplication is performed first
SELECT 10 + 5 * 2;
-- Output: 20

-- Parentheses are evaluated first
SELECT (10 + 5) * 2;
-- Output: 30