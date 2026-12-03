SELECT c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 100
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

SELECT employee_id, employee_name
FROM employees
WHERE department_id = ( 
      SELECT department_id
      FROM departments
      WHERE department_name = 'FINANCE'
 );