CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE departments (
    emp_id INT,
    department_name VARCHAR(100),
    FOREIGN KEY (emp_id) REFERENCES employees(id)
);

INSERT INTO employees (id, name) VALUES
(1, 'Anjali'),
(2, 'Rohan'),
(3, 'Meena');

INSERT INTO departments (emp_id, department_name) VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');


SELECT employees.id, employees.name, departments.department_name
FROM employees
LEFT JOIN departments ON employees.id = departments.emp_id;

SELECT employees.id, employees.name, departments.department_name
FROM employees
INNER JOIN departments ON employees.id = departments.emp_id;

SELECT departments.emp_id, employees.name, departments.department_name
FROM departments
LEFT JOIN employees ON departments.emp_id = employees.id;
