USE northwind;

-- 2.List the product id, product name, and unit price of every product
SELECT ProductID, 
    ProductName, 
    UnitPrice
FROM products;

-- 3.List the product id, product name, and unit price of every product in ascending order by price
SELECT ProductID, 
    ProductName, 
    UnitPrice
FROM products
ORDER BY UnitPrice ASC;

-- 4.Unit price is $7.50 or less
SELECT ProductID, 
    ProductName, 
    UnitPrice
FROM products
WHERE UnitPrice <= 7.50
ORDER BY UnitPrice ASC;

-- 5.Products with at least 100 units on hand. Descending order by price
SELECT ProductID, 
    ProductName, 
    UnitPrice,
    UnitsInStock
FROM products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

-- 6.Products with at least 100 units on hand. Descending order by price.
-- If two or more have the same price, list in ascending order by product name
SELECT ProductID,
    ProductName,
    UnitPrice,
    UnitsInStock
FROM products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, 
    ProductName ASC;

-- 7.Products that we carry where we have no units on hand, but 1 or
-- more units of them on backorder? Order them by product name.
SELECT ProductID,
    ProductName,
    UnitPrice,
    UnitsInStock,
    UnitsOnOrder
FROM products
WHERE UnitsInStock = 0
    AND UnitsOnOrder >= 1
ORDER BY UnitPrice DESC, 
    ProductName ASC;

-- 9.lists all of the columns and all the rows of the categories table.
-- What is the category id of seafood?
SELECT * 
FROM `northwind`.`Categories`;

-- 10.Examine the Products table. How does it identify the type (category) of each item
-- sold? Write a query to list all of the seafood items we carry.
SELECT ProductID,
    ProductName,
    CategoryID
FROM products
WHERE CategoryID = '8';

-- 11.What are the first and last names of all of the Northwind employees?
SELECT FirstName,
    LastName
FROM Employees;

-- 12.What employees have "manager" in their titles?
SELECT FirstName,
    LastName,
    Title
FROM Employees
WHERE title LIKE '%manager%';

-- 13.List the distinct job titles in employees.
SELECT DISTINCT title
FROM Employees;

-- 14. What employees have a salary that is between $2000 and $2500?
SELECT FirstName,
    LastName,
    Title,
    Salary
FROM Employees
WHERE Salary >= 2000 AND
    Salary <= 2500;

-- 15.List all the information about all of Northwind's suppliers
SELECT *
FROM Suppliers;

-- 16. Examine the Products table. How do you know what supplier supplies each product? 
-- Write a query to list all the items that "Tokyo Traders" supplies to Northwind
SELECT ProductName,
    SupplierId
FROM products
WHERE SupplierId = '4';