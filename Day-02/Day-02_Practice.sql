-- =====================================================
-- SQL LEARNING JOURNEY
-- DAY 02: DATA MANIPULATION AND TABLE ALTERATIONS
-- =====================================================


-- SECTION 1: SETUP

-- Q1. Create a database named Day02Task and select it.
CREATE DATABASE Day02Task;
USE Day02Task;

-- Q2. Create a table named Products with the following columns:
-- ProductID INT PRIMARY KEY
-- ProductName VARCHAR(50)
-- Category VARCHAR(50)
-- Price DECIMAL(10,2)
-- Stock INT

CREATE TABLE Products(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
    );
    
-- Q3. Insert six product records with ProductID 1 to 6.
-- Leave Category NULL for two, Price NULL for one and Stock NULL for one.

INSERT INTO Products VALUES
(1, 'Laptop',NULL, 55000.00, 10),
(2, 'Smartphone', 'Electronics', 25000.00, 20),
(3, 'Office Chair', 'Furniture',NULL, 15),
(4, 'Keyboard',NULL, 1200.00, 30),
(5, 'Washing Machine', 'Appliances', 32000.00,NULL),
(6, 'Headphones', 'Accessories', 2500.00, 25);

-- Q4. Display all records from Products.
SELECT* FROM Products;

-- SECTION 2: NULL VALUES

-- Q5. Find products with no Category.
SELECT* FROM Products WHERE Category IS NULL;

-- Q6. Find products that have a Price.
SELECT* FROM Products WHERE Price IS NOT NULL;

-- Q7. Find products with no Stock value.
SELECT* FROM Products WHERE Stock IS NULL;

-- Q8. Find products where Category or Price is NULL.
SELECT* FROM Products WHERE Category IS NULL OR Price IS NULL;

-- SECTION 3: UPDATE STATEMENT

-- Q9. Set a Category for one product that has none.
UPDATE Products SET Category='Electronics' WHERE ProductID=1;

-- Q10. Set a Price for the product that has none.
UPDATE Products SET Price=5000 WHERE ProductID=3;

-- Q11. Change the Stock of ProductID 1 to 50.
UPDATE Products SET Stock=50 WHERE ProductID=1;

-- Q12. Update the name and price of ProductID 2.
UPDATE Products SET ProductName="IPhone",Price=65000 WHERE
ProductID=2;

-- Q13. Increase the price of ProductID 3 by 10 percent.
UPDATE Products SET Price=Price*1.10 WHERE ProductID=3;

-- SECTION 4: DELETE STATEMENT

-- Q14. Delete the product with ProductID 6.
DELETE FROM Products WHERE ProductID=6;

-- Q15. Delete ProductID 4 and ProductID 5 in one statement.
DELETE FROM Products WHERE ProductID=4 OR ProductID=5;

-- Q16. Display the remaining products.
SELECT* FROM Products;

-- SECTION 5: ALTER TABLE

-- Q17. Add a column named Brand VARCHAR(50).
ALTER TABLE Products ADD COLUMN Brand VARCHAR(50);

-- Q18. Add two columns in one statement:
-- Rating INT
-- AddedDate DATE

ALTER TABLE Products ADD COLUMN Rating INT,
ADD COLUMN AddedDate DATE;

-- Q19. Change Brand to VARCHAR(100).
ALTER TABLE Products CHANGE COLUMN Brand Brand VARCHAR(100);
DESC Products;

-- Q20. Change Rating to DECIMAL(3,1).
ALTER TABLE Products CHANGE COLUMN Rating Rating DECIMAL(3,1);

-- Q21. Drop the AddedDate column.
ALTER TABLE Products DROP COLUMN AddedDate;

-- Q22. Display the structure of the Products table.
DESC Products;

-- Q23. Drop the Rating column and display all records.
ALTER TABLE Products DROP COLUMN Rating;

-- =====================================================
-- END OF DAY 02 PRACTICE
-- =====================================================
