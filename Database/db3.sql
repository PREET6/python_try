SELECT city, COUNT(*) AS total_employees
FROM employees
GROUP BY city;

SELECT department_id, AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;

SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;