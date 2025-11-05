use ub;
CREATE TABLE employeess (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50)
);
INSERT INTO employeess VALUES
(1, 'Alice', 'IT'),
(2, 'Bob', 'HR'),
(3, 'Charlie', 'Finance');
CREATE TABLE Orderss (
id INT PRIMARY KEY,
Customer VARCHAR(50),
Amount int
);
INSERT INTO Orderss VALUES
(1, 'Alice', 400),
(2, 'Bob', 500),
(3, 'Charlie', 650);

SELECT DISTINCT name
FROM employeess;
SELECT name, department
FROM employeess
WHERE Department IN ('HR', 'Finance');
SELECT *FROM employeess;
SELECT Name
FROM Employeess
WHERE Department NOT IN ('IT');
SELECT Customer, Amount
FROM Orderss
WHERE Amount BETWEEN 300 AND 600;
SELECT Customer, Amount
FROM Orderss
WHERE Amount NOT BETWEEN 300 AND 600;
SELECT Customer, Amount
FROM Orderss
WHERE Amount BETWEEN 300 AND 600
ORDER BY Amount DESC;
 


