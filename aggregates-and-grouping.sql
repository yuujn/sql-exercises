USE northwind;

-- 1.
SELECT COUNT(*) FROM suppliers;

-- 2.
SELECT SUM(employees.Salary) FROM employees;

-- 3.
SELECT MIN(products.UnitPrice) FROM products;

-- 4.
SELECT AVG(products.UnitPrice) FROM products;

-- 5.
SELECT MAX(products.UnitPrice) FROM products;

-- 6.
SELECT SupplierID, COUNT(*)
FROM products
GROUP BY SupplierID;

-- 7.
SELECT products.CategoryID, AVG(products.UnitPrice)
FROM products
GROUP BY CategoryID;

-- 8.
SELECT products.SupplierID, COUNT(*)
FROM products
GROUP BY SupplierID
HAVING COUNT(*) >= 5;

-- 9.
SELECT products.ProductID, products.ProductName, products.UnitPrice * products.UnitsInStock AS inventoryValue
FROM products
ORDER BY inventoryValue DESC, products.ProductName;
