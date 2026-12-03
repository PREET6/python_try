SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 70000 THEN 'High Salary'
        WHEN salary >= 50000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employees;


SELECT
    COUNT(CASE WHEN salary >= 70000 THEN 1 END) AS high_salary,
    COUNT(CASE WHEN salary >= 50000 AND salary < 70000 THEN 2 END) AS medium_salary,
    COUNT(CASE WHEN salary < 50000 THEN 1 END) AS low_salary
FROM employees;


SELECT *,
    CASE 
        WHEN status = 'Delivered' THEN 'Order Completed'
        WHEN status = 'Pending' THEN 'Order In-progress'
        WHEN status = 'Cancelled' THEN 'Order Not Completed'
    END AS current_status
FROM orders;