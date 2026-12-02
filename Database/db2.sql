SELECT employee_name, salary
FROM employees;

SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 5;

UPDATE employees
SET salary = "65000"
WHERE employee_name = 'Rahul Sharma';

SELECT DISTINCT city
FROM employees;

SELECT * FROM employees
WHERE salary > 60000 AND city IN ('Delhi','Pune');