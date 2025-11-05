create database ub;
use ub;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT
);

CREATE TABLE departments (
     dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Alice', 10),
(2, 'Bob', 20),
(3, 'Charlie', 30);

select * from employees;
INSERT INTO departments VALUES
(10, 'HR'),
(20, 'IT'),
(40, 'Finance');

select * from departments;


SELECT * FROM employees NATURAL JOIN departments;

SELECT e.emp_id, e.name, d.dept_name FROM employees e JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_id, e.name, d.dept_name FROM employees e INNER JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_id, e.name, d.dept_name FROM employees e LEFT JOIN departments d ON e.dept_id = d.dept_id;

-- SELECT e.emp_id, e.name, d.dept_name FROM employees e Outer JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_id, e.name, d.dept_name
FROM employees e
FULL OUTER JOIN departments d
  ON e.dept_id = d.dept_id
  
  SELECT e.emp_id, e.name, d.dept_name
FROM employees e
LEFT JOIN departments d
    ON e.dept_id = d.dept_id
UNION
SELECT e.emp_id, e.name, d.dept_name
FROM employees e
RIGHT JOIN departments d
    ON e.dept_id = d.dept_id;

