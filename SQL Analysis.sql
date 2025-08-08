-- ========================
-- SCHEMA: HR Database
-- ========================


-- Create a new database
CREATE DATABASE IF NOT EXISTS hr_database;
USE hr_database;

DROP TABLE IF EXISTS employees;
-- Create a table for the HR data
CREATE TABLE employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Age FLOAT,
    Salary INT,
    JoiningDate DATE,
    MaritalStatus VARCHAR(20),
    Gender CHAR(1),
    ExperienceInYears INT,
    MonthlyIncome INT,
    PerformanceRating INT,
    Attrition VARCHAR(5),
    LastPromotionYear INT,
    Overtime VARCHAR(5)
);

-- ========================
-- ANALYSIS QUERIES
-- ========================

-- 1. Get all employees
SELECT * FROM employees;

-- 2. Count total employees
SELECT COUNT(*) AS total_employees FROM employees;

-- 3. List all departments
SELECT DISTINCT Department FROM employees;

-- 4. Count of employees by department
SELECT Department, COUNT(*) AS department_count FROM employees GROUP BY Department;

-- 5. Average salary by department
SELECT Department, AVG(Salary) AS avg_salary FROM employees GROUP BY Department;

-- 6. Employees who left the company (Attrition = 'Yes')
SELECT * FROM employees WHERE Attrition = 'Yes';

-- 7. Employees with more than 10 years of experience
SELECT * FROM employees WHERE ExperienceInYears > 10;

-- 8. Top 5 highest paid employees
SELECT * FROM employees ORDER BY Salary DESC LIMIT 5;

-- 9. Gender distribution
SELECT Gender, COUNT(*) AS count FROM employees GROUP BY Gender;

-- 10. Number of employees who received promotions after 2020
SELECT COUNT(*) AS recent_promotions FROM employees WHERE LastPromotionYear > 2020;

-- 11. Employees working overtime
SELECT * FROM employees WHERE Overtime = 'Yes';

-- 12. Average monthly income by performance rating
SELECT PerformanceRating, AVG(MonthlyIncome) AS avg_income FROM employees GROUP BY PerformanceRating;

-- 13. Employees joined before 2015
SELECT * FROM employees WHERE JoiningDate < '2015-01-01';

-- 14. Employees eligible for promotion (no promotion in last 10+ years)
SELECT * FROM employees WHERE (YEAR(CURDATE()) - LastPromotionYear) > 10;

-- 15. Salary range distribution
SELECT 
  CASE 
    WHEN Salary < 50000 THEN 'Low'
    WHEN Salary BETWEEN 50000 AND 100000 THEN 'Medium'
    ELSE 'High'
  END AS salary_bracket,
  COUNT(*) AS count
FROM employees
GROUP BY salary_bracket;
