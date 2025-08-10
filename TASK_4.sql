create database Employees

use Employees

CREATE TABLE Employees(
    employee_id INT,
    name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2)
)

INSERT INTO Employees (employee_id, name, department, salary) VALUES
(1, 'Alice', 'HR', 45000),
(2, 'Bob', 'HR', 52000),
(NULL, 'Charlie', 'HR', 48000),  -- employee_id is NULL
(3, 'David', 'IT', 60000),
(4, 'Eva', 'IT', 65000),
(5, 'Frank', 'Finance', 70000),
(6, 'Grace', 'Finance', 72000)

select * from Employees

SELECT 
    SUM(salary) AS total_salary,
    COUNT(employee_id) AS total_employees,  -- NULLs ignored
    COUNT(*) AS total_rows,                 -- counts all rows
    AVG(salary) AS average_salary
FROM Employees


SELECT 
    department,
    SUM(salary) AS total_salary,
    COUNT(employee_id) AS total_employees,
    AVG(salary) AS average_salary
FROM Employees
GROUP BY department


SELECT 
    department,
    SUM(salary) AS total_salary,
    COUNT(employee_id) AS total_employees,
    AVG(salary) AS average_salary
FROM Employees
GROUP BY department
HAVING AVG(salary) > 50000
