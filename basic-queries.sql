-- Basic Queries (Workbook 7a, p. 50)
-- Run one query at a time: click inside it, then Cmd+Shift+Enter / Ctrl+Shift+Enter.
USE northwind;

-- 1. What is the name of the table that holds the items Northwind sells?
-- Answer: products

-- 2. The product id, product name, and unit price of every product
SELECT ProductID, ProductName, UnitPrice
FROM products;

-- 3. Same as 2, sorted by price, lowest first
SELECT ProductID, ProductName, UnitPrice
FROM products
ORDER BY UnitPrice;

-- 4. Products with a unit price of $7.50 or less
SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE UnitPrice <= 7.50;

-- 5. Products with at least 100 units on hand, highest price first
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

-- 6. Same as 5; same price? Alphabetical by product name
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, ProductName;

-- 7. Products with no units on hand but 1 or more on backorder, by product name
SELECT ProductID, ProductName, UnitsInStock, UnitsOnOrder
FROM products
WHERE UnitsInStock = 0 AND UnitsOnOrder >= 1
ORDER BY ProductName;

-- 8. What is the name of the table that holds the categories of items?
-- Answer: categories

-- 9. All columns and rows of categories. What is the category id of seafood?
SELECT *
FROM categories;
-- Answer: Seafood is CategoryID 8

-- 10. How does products identify each item's category? List all seafood items.
-- Answer: the CategoryID column in products holds the category's ID
--         (a foreign key to categories.CategoryID)
SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE CategoryID = 8;

-- 11. First and last names of all employees
SELECT FirstName, LastName
FROM employees;

-- 12. Employees with "manager" in their titles
SELECT FirstName, LastName, Title
FROM employees
WHERE Title LIKE '%manager%';

-- 13. The distinct job titles in employees
SELECT DISTINCT Title
FROM employees;

-- 14. Employees with a salary between $2000 and $2500
SELECT FirstName, LastName, Salary
FROM employees
WHERE Salary BETWEEN 2000 AND 2500;

-- 15. All information about all suppliers
SELECT *
FROM suppliers;

-- 16. How do you know who supplies each product? List everything Tokyo Traders supplies.
-- Answer: the SupplierID column in products (a foreign key to suppliers.SupplierID)
-- Step 1: find Tokyo Traders' ID
SELECT SupplierID, CompanyName
FROM suppliers
WHERE CompanyName = 'Tokyo Traders';
-- Step 2: use that ID (4 in standard Northwind)
SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE SupplierID = 4;