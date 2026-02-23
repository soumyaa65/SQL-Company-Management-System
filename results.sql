-- Show all employees
SELECT * FROM employees;

-- Show join result
SELECT e.emp_name, d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;

-- Show salary ranking
SELECT emp_id, salary,
RANK() OVER (ORDER BY salary DESC) AS rank_salary
FROM salaries;