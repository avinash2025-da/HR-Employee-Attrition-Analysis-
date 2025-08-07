CREATE DATABASE hr_data;
USE hr_data;

SELECT * FROM employees LIMIT 10;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM employees WHERE Attrition = 1;

SELECT Department, COUNT(*) AS total, 
       SUM(Attrition) AS attrition_count
FROM employees
GROUP BY Department;

DESCRIBE employees;

SELECT DISTINCT JobRole FROM employees;
SELECT Department, COUNT(*) AS total_employees
FROM employees
GROUP BY Department;

SELECT 
  COUNT(*) AS total_employees,
  SUM(Attrition) AS total_attrition,
  ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_percentage
FROM employees;

SELECT Gender, 
       COUNT(*) AS total, 
       SUM(Attrition) AS attrition_count,
       ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_percentage
FROM employees
GROUP BY Gender;

SELECT JobRole, 
       ROUND(AVG(MonthlyIncome), 2) AS avg_income
FROM employees
GROUP BY JobRole
ORDER BY avg_income DESC;

SELECT *
FROM employees
WHERE OverTime = 'Yes' AND Attrition = 1;

SELECT EmployeeNumber, JobRole, MonthlyIncome
FROM employees
ORDER BY MonthlyIncome DESC
LIMIT 10;

SELECT Department, 
       ROUND(AVG(TotalWorkingYears), 2) AS avg_experience
FROM employees
GROUP BY Department;

SELECT 
  CASE 
    WHEN Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN Age BETWEEN 26 AND 35 THEN '26-35'
    WHEN Age BETWEEN 36 AND 45 THEN '36-45'
    WHEN Age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+'
  END AS age_group,
  COUNT(*) AS total,
  SUM(Attrition) AS attrition_count,
  ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_percentage
FROM employees
GROUP BY age_group
ORDER BY age_group;

SELECT Attrition, 
       ROUND(AVG(MonthlyIncome), 2) AS avg_income
FROM employees
GROUP BY Attrition;

CREATE VIEW employee_attrition_summary AS
SELECT 
  Department,
  JobRole,
  Gender,
  OverTime,
  Age,
  MonthlyIncome,
  TotalWorkingYears,
  Attrition
FROM employees;
