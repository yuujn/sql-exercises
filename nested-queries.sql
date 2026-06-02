USE northwind;


-- 1.
SELECT products.ProductName
FROM products
WHERE products.UnitPrice = (SELECT MAX(products.UnitPrice) FROM products);

-- 2.
SELECT orders.OrderID, orders.ShipName, orders.ShipAddress
FROM orders
WHERE orders.ShipVia = (SELECT shippers.ShipperID
                        FROM shippers
						WHERE shippers.CompanyName = 'Federal Shipping');

-- 3.
SELECT DISTINCT OrderID
FROM `order details`
WHERE ProductID = (SELECT ProductID
                   FROM products
                   WHERE products.ProductName = 'Sasquatch Ale');

-- 4.
SELECT CONCAT(employees.firstName, ' ', employees.lastName) AS name
FROM employees
WHERE employees.EmployeeID = (SELECT EmployeeID
                              FROM orders
                              WHERE orders.OrderID = 10266);

-- 5.
SELECT customers.ContactName AS name
FROM customers
WHERE customers.CustomerID = (SELECT CustomerID
                              FROM orders
                              WHERE orders.OrderID = 10266);

