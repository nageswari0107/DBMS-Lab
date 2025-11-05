use ub;
CREATE TABLE departments1 (
emp_id INT PRIMARY KEY ,
salary int ,
name VARCHAR(50)
);
INSERT INTO departments VALUES
(1,10000,'ram'),
(2,20000,'krish');


SELECT name FROM employees
UNION
SELECT name FROM departments1;

SELECT name FROM employees
UNION ALL
SELECT name FROM departments1;


SELECT *
FROM employees
ORDER BY salary DESC;

SELECT *
FROM employees
ORDER BY name ASC;