USE northwind;


-- 1. products

-- 2.
SELECT ProductID, ProductName, UnitPrice
FROM northwind.products;

-- 3.
SELECT ProductID, ProductName, UnitPrice
FROM northwind.products
ORDER BY UnitPrice;

-- 4.
SELECT ProductID, ProductName, UnitPrice
FROM northwind.products
WHERE UnitPrice <= 7.50;

-- 5.
SELECT ProductId, ProductName, UnitPrice, UnitsInStock
FROM northwind.products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

-- 6.
SELECT ProductId, ProductName, UnitPrice, UnitsInStock
FROM northwind.products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, ProductName ASC;

-- 7.
SELECT ProductId, ProductName, UnitPrice, UnitsInStock, UnitsOnOrder
FROM northwind.products
WHERE UnitsInStock = 0 AND UnitsOnOrder >= 1
ORDER BY ProductName;

-- 8. categories

-- 9. 8
SELECT * FROM northwind.categories;

-- 10.
SELECT *
FROM northwind.products
WHERE CategoryID = 8;

-- 11.
SELECT FirstName, LastName
FROM employees;

-- 12.
SELECT EmployeeID, FirstName, LastName, Title
FROM employees
WHERE Title LIKE '%manager%';

-- 13.
SELECT DISTINCT Title
FROM employees;

-- 14.
SELECT EmployeeID, FirstName, LastName, Salary
FROM employees
WHERE Salary >= 2000 AND Salary <= 2500;

-- 15.
SELECT * FROM suppliers;

-- 16.
SELECT ProductID, ProductName
FROM products
WHERE SupplierID = 4;
