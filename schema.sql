-- Create Database
CREATE DATABASE IF NOT EXISTS company_management_system;
USE company_management_system;

-- Departments table
CREATE TABLE departments(
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(100)
);

-- Employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    hire_date DATE,
    dept_id INT,
    FOREIGN KEY(dept_id) REFERENCES departments(dept_id)
);

-- Projects table
CREATE TABLE projects(
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(50),
    start_date DATE,
    end_date DATE
);

-- Employee Projects (Many-to-Many)
CREATE TABLE employee_projects(
    emp_id INT,
    project_id INT,
    PRIMARY KEY(emp_id, project_id),
    FOREIGN KEY(emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY(project_id) REFERENCES projects(project_id)
);

-- Salaries table
CREATE TABLE salaries(
    salary_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    salary DECIMAL(10,2),
    salary_date DATE,
    FOREIGN KEY(emp_id) REFERENCES employees(emp_id)
);

-- Attendance table
CREATE TABLE attendance(
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    attendance_date DATE,
    status VARCHAR(20),
    FOREIGN KEY(emp_id) REFERENCES employees(emp_id)
);