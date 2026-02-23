INSERT INTO departments (dept_name,location)
VALUES
('IT', 'Pune'),
('HR', 'Delhi'),
('Finance', 'Delhi');

INSERT INTO employees (emp_name, email,phone,hire_date,dept_id)
VALUES
('Soumya','soumya@gmail.com', '9876543211', '2023-01-10',1),
('Rahul', 'rahul@gmail.com', '9876543213', '2022-05-12', 2),
('Priya', 'priya@gmail.com', '9876543212', '2021-03-15', 1);

INSERT INTO projects (project_name, start_date, end_date)
VALUES
('Project A', '2023-01-01', '2023-06-01'),
('Project B', '2023-02-01', '2023-07-01');

INSERT INTO employee_projects (emp_id, project_id)
VALUES
(1,1),
(2,2),
(3,1);

INSERT INTO salaries (emp_id, salary,salary_date)
VALUES
(1,50000,'2024-01-01'),
(2,60000,'2024-01-01'),
(3,55000,'2024-01-01');