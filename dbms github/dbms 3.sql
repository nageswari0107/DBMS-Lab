use ub;
-- First table: Customers (Primary Key)
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

-- Second table: Orders (Foreign Key referencing Customers)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE NOT NULL,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert data into Customers table
INSERT INTO Customers (CustomerID, Name, Email)
VALUES
(1, 'Alice Johnson', 'alice@example.com'),
(2, 'Bob Smith', 'bob@example.com'),
(3, 'Charlie Brown', 'charlie@example.com');

-- Insert data into Orders table
INSERT INTO Orders (OrderID, OrderDate, CustomerID)
VALUES
(101, '2025-08-01', 1),  -- Alice's order
(102, '2025-08-05', 2),  -- Bob's order
(103, '2025-08-06', 1),  -- Alice again
(104, '2025-08-08', 3);  -- Charlie's order


SELECT CONCAT(product, ' ', category) AS FullName
FROM sales;


SELECT LOWER(category) AS LowerName
FROM sales;

SELECT UPPER(Category) AS UpperName
FROM sales;

SELECT LENGTH(Category) AS NameLength
FROM sales;

SELECT SUBSTRING(category, 1, 3) AS ShortName
FROM sales;

SELECT REPLACE('SQL Tutorial', 'SQL', 'MySQL') AS NewText;

SELECT TRIM('   Hello   ') AS CleanText;

SELECT LTRIM('   Hello DCDDV  DCDVDV        ') AS CleanText;

SELECT RTRIM(' FGGGGG  Hello   DBFBFDBF') AS CleanText;

