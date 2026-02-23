USE company_management_system;

DELIMITER //

CREATE PROCEDURE GetEmployeeSalary(IN empId INT)
BEGIN
    SELECT e.emp_name, s.salary
    FROM employees e
    JOIN salaries s ON e.emp_id = s.emp_id
    WHERE e.emp_id = empId;
END //

DELIMITER ;

-- Call procedure
CALL GetEmployeeSalary(1);