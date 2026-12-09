USE northwind;
-- 1. Add a new supplier.
INSERT INTO suppliers (CompanyName, ContactName, City, Country, Phone)
VALUES ('Lone Star Pies', 'Jade Dasi', 'Austin', 'USA', '(512) 555-0100');

SELECT SupplierID, CompanyName
FROM suppliers
WHERE CompanyName = 'Lone Star Pies';

-- 2. Add a new product provided by that supplier
INSERT INTO products (ProductName, SupplierID, CategoryID, UnitPrice, UnitsInStock, Discontinued)
VALUES ('Texas Pecan Pie', 30, 3, 20.00, 25, 0);

SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE ProductName = 'Texas Pecan Pie';

-- 3. List all products and their suppliers.
SELECT products.ProductID, products.ProductName, suppliers.CompanyName
FROM products
JOIN suppliers
  ON products.SupplierID = suppliers.SupplierID
ORDER BY products.ProductName;

-- 4. Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;

-- 5. List the products and prices of all products from that supplier.
SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE SupplierID = 30;

-- 6. Delete the new product.
DELETE FROM products
WHERE ProductID = 78;

-- 7. Delete the new supplier.
DELETE FROM suppliers
WHERE SupplierID = 30;

-- 8. List all products.
SELECT *
FROM products;

-- 9. List all suppliers..
SELECT *
FROM suppliers;
