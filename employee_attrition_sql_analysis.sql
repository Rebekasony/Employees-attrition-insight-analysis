CREATE DATABASE employee_attrition;
USE employee_attrition;
show tables;

SELECT * FROM employee_data LIMIT 5;

SELECT department, 
COUNT(*) AS total,
SUM(attrition) AS attrition_count
FROM employee_data
GROUP BY department;

DESCRIBE employee_data;

 
SELECT Jobrole, AVG(Monthlyincome) AS avg_salary
FROM employee_data
GROUP BY Jobrole
ORDER BY avg_salary DESC;

 
SELECT gender, COUNT(*) 
FROM employee_data
GROUP BY gender;

DESCRIBE employee_data;


SELECT 
    yearsatcompany,
    COUNT(*) AS total_employees,
    SUM(attrition) AS employees_left,
    ROUND((SUM(attrition) / COUNT(*)) * 100, 2) AS attrition_rate
FROM employee_data
GROUP BY yearsatcompany
ORDER BY yearsatcompany;


SELECT 
    overtime,
    COUNT(*) AS total_employees,
    SUM(attrition) AS employees_left,
    ROUND((SUM(attrition) / COUNT(*)) * 100, 2) AS attrition_rate
FROM employee_data
GROUP BY overtime;
