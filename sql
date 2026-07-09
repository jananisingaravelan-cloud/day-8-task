-- =========================================
-- DAY 8 SQL FOR DATA ANALYSIS
-- =========================================

-- =========================================
-- CREATE DATABASE
-- =========================================

CREATE DATABASE Retaildb;
USE Retaildb;

-- =========================================
-- Create Customer Table
-- =========================================

CREATE TABLE Customers (
    CustomerID INT,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

-- =========================================
-- Insert Customer Data
-- =========================================

INSERT INTO Customers VALUES
(1,'Jaanu','Cuddalore'),
(2,'Praveen','tirupur'),
(3,'Amirthaa','Karur'),
(4,'Sujitha','Kalakurchi'),
(5,'Anitha','Coimbatore');

-- =========================================
-- Create Orders Table
-- =========================================

CREATE TABLE Orders (
    OrderID INT,
    CustomerID INT,
    Category VARCHAR(30),
    Amount INT
);

-- =========================================
-- Insert Order Data
-- =========================================

INSERT INTO Orders VALUES
(101,1,'Clothing',25000),
(102,2,'Furniture',18000),
(103,3,'Clothing',35000),
(104,4,'Groceries',5000),
(105,5,'Electronics',42000),
(106,5,'Clothing',6000),
(107,3,'Furniture',15000),
(108,1,'Electronics',30000),
(109,4,'Groceries',7000);


-- ====================================
-- QUERY 1
-- Display all customers
-- ====================================

SELECT * FROM Customers;

-- ====================================
-- QUERY 2
-- Display all orders
-- ====================================

SELECT * FROM Orders;

-- ====================================
-- QUERY 3
-- Orders above 20000
-- ====================================

SELECT *
FROM Orders
WHERE Amount > 20000;

-- ====================================
-- QUERY 4
-- Sort orders by amount
-- ====================================

SELECT *
FROM Orders
ORDER BY Amount DESC;

-- ====================================
-- QUERY 5
-- Top 3 highest orders
-- ====================================

SELECT *
FROM Orders
ORDER BY Amount DESC
LIMIT 5;

-- ====================================
-- QUERY 6
-- Total sales by category
-- ====================================

SELECT Category,
       SUM(Amount) AS TotalSales
FROM Orders
GROUP BY Category;

-- ====================================
-- QUERY 7
-- Average amount by category
-- ====================================

SELECT Category,
       AVG(Amount) AS AverageSales
FROM Orders
GROUP BY Category;

-- ====================================
-- QUERY 8
-- INNER JOIN
-- ====================================

SELECT Customers.CustomerName,
       Orders.OrderID,
       Orders.Category,
       Orders.Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- ====================================
-- QUERY 9
-- HAVING Clause
-- ====================================

SELECT Category,
       SUM(Amount) AS TotalSales
FROM Orders
GROUP BY Category
HAVING SUM(Amount) > 30000;

-- ====================================
-- QUERY 10
-- CASE Statement
-- ====================================

SELECT OrderID,
       Amount,
       CASE
           WHEN Amount > 30000 THEN 'High'
           ELSE 'Low'
       END AS SalesLevel
FROM Orders;

-- ====================================
-- QUERY 11
-- Subquery
-- Orders above average amount
-- ====================================

SELECT *
FROM Orders
WHERE Amount > 
(
    SELECT AVG(Amount)
    FROM Orders
);
