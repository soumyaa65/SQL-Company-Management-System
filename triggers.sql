USE company_management_system;

CREATE TABLE salary_log(
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    salary DECIMAL(10,2),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER after_salary_insert
AFTER INSERT ON salaries
FOR EACH ROW
BEGIN
    INSERT INTO salary_log(emp_id, salary)
    VALUES(NEW.emp_id, NEW.salary);
END //

DELIMITER ;