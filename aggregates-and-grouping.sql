-- Aggregates and Grouping (Workbook 7a, p. 66)
USE northwind;

-- 1. How many suppliers are there? Use a query!
SELECT COUNT(*) AS SupplierCount
FROM suppliers;

-- 2. What is the sum of all the employee's salaries?
SELECT SUM(Salary) AS TotalSalaries
FROM employees;

-- 3. What is the price of the cheapest item that Northwind sells?
SELECT MIN(UnitPrice) AS CheapestPrice
FROM products;

-- 4. What is the average price of items that Northwind sells?
SELECT AVG(UnitPrice) AS AveragePrice
FROM products;

-- 5. What is the price of the most expensive item that Northwind sells?
SELECT MAX(UnitPrice) AS HighestPrice
FROM products;

-- 6. What is the supplier ID of each supplier and the number of items they supply?
-- You can answer this query by only looking at the Products table.
SELECT SupplierID, COUNT(*) AS ItemCount
FROM products
GROUP BY SupplierID;

-- 7. What is the category ID of each category and the average price of each item in the category?
-- You can answer this query by only looking at the Products table.
SELECT CategoryID, AVG(UnitPrice) AS AveragePrice
FROM products
GROUP BY CategoryID;

-- 8. For suppliers that provide at least 5 items to Northwind, what is the supplier ID of each supplier and the number of items they supply? 
-- You can answer this query by only looking at the Products table.
SELECT SupplierID, COUNT(*) AS ItemCount
FROM products
GROUP BY SupplierID
HAVING COUNT(*) >= 5;

-- 9. List the product id, product name, and inventory value (unit price * units on hand). 
-- Sort the results in descending order by value. If two or more have the same value, order by product name.
SELECT ProductID, ProductName, UnitPrice * UnitsInStock AS InventoryValue
FROM products
ORDER BY InventoryValue DESC, ProductName;