USE company_practice;

SELECT city, AVG(salary) AS average_salary
FROM employees
GROUP BY city 
HAVING AVG(salary)>50000;

SELECT city, COUNT(*) AS total_employees
FROM employees
GROUP BY city
HAVING COUNT(*) > 2;

SELECT category, COUNT(*) AS Total_Products
FROM products
GROUP BY category
HAVING COUNT(*)>2;

SELECT status, COUNT(*) AS AA
FROM orders
GROUP BY status
HAVING COUNT(*) > 2;