USE northwind;

-- 1.
INSERT INTO suppliers (CompanyName)
VALUES ('Team Rocket');

-- Helper variable, because we're relying on auto-increment to assign our supplier ID.
SET @team_rocket = LAST_INSERT_ID();

-- 2.
INSERT INTO products (ProductName, SupplierID, UnitPrice)
VALUES ('Meowth Shaving Cream', @team_rocket, 20.00);
SET @meowth_shaving_cream = LAST_INSERT_ID();

-- 3.
SELECT products.ProductName, suppliers.CompanyName
FROM products
LEFT JOIN suppliers
       ON products.SupplierID = suppliers.SupplierID;

-- 4.
UPDATE products
SET products.UnitPrice = products.UnitPrice * 1.15
WHERE products.ProductID = @meowth_shaving_cream;

-- 5.
SELECT products.ProductName, products.UnitPrice
FROM products
WHERE products.SupplierID = @team_rocket;

-- 6.
DELETE FROM products
WHERE products.ProductID = @meowth_shaving_cream;

-- 7.
DELETE FROM suppliers
WHERE suppliers.SupplierID = @team_rocket;

-- 8.
SELECT products.ProductName
FROM products;

-- 9.
SELECT suppliers.CompanyName
FROM suppliers;
