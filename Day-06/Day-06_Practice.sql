-- =====================================================
-- SQL LEARNING JOURNEY
-- DAY 06: SQL FUNCTIONS, FILTERING & DATABASE CONCEPTS
-- =====================================================


-- SECTION 1: SETUP

-- Create database and select it.
CREATE DATABASE Day06Task;
USE Day06Task;

-- Create Employees table.

CREATE TABLE Employees(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    JobTitle VARCHAR(50),
    City VARCHAR(50),
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2),
    JoiningDate DATE,
    Email VARCHAR(100)
);

-- Insert 12 employee records.

INSERT INTO Employees VALUES
(1, 'Rahul', 'IT', 'Data Analyst', 'Mumbai', 45000, 5000, '2022-01-15', 'rahul@gmail.com'),
(2, 'Priya', 'HR', 'HR Executive', 'Pune', 35000, NULL, '2021-06-20', 'priya@gmail.com'),
(3, 'Amit', 'IT', 'Python Developer', 'Mumbai', 60000, 8000, '2020-03-10', 'amit@gmail.com'),
(4, 'Sneha', 'Finance', 'Accountant', 'Nashik', 40000, 3000, '2023-02-12', 'sneha@gmail.com'),
(5, 'Karan', 'Sales', 'Sales Executive', 'Mumbai', 30000, NULL, '2022-08-25', 'karan@gmail.com'),
(6, 'Neha', 'IT', 'Data Analyst', 'Pune', 50000, 6000, '2021-11-05', 'neha@gmail.com'),
(7, 'Rohan', 'HR', 'HR Manager', 'Mumbai', 55000, 7000, '2019-07-18', 'rohan@gmail.com'),
(8, 'Pooja', 'Finance', 'Financial Analyst', 'Pune', 48000, NULL, '2022-04-30', 'pooja@gmail.com'),
(9, 'Vikas', 'Sales', 'Sales Manager', 'Nashik', 65000, 10000, '2018-09-14', 'vikas@gmail.com'),
(10, 'Anjali', 'IT', 'Web Developer', 'Mumbai', 42000, NULL, '2023-05-22', 'anjali@gmail.com'),
(11, 'Sahil', 'Sales', 'Sales Coordinator', 'Pune', 32000, 2000, '2024-01-10', 'sahil@gmail.com'),
(12, 'Meera', 'Finance', 'Accountant', 'Mumbai', 38000, NULL, '2023-09-08', 'meera@gmail.com');


-- =====================================================
-- SECTION 2: AGGREGATE FUNCTIONS
-- =====================================================

-- Q1. Find the total number of employees, total salary
-- and average salary of all employees.
SELECT COUNT(EmployeeID) AS NO_OF_EMP, SUM(Salary) AS TOTAL_SALARY,
AVG(Salary) AS AVG_SALARY FROM Employees;

-- Q2. Find the highest and lowest salary among employees.
SELECT MAX(Salary) AS HIGH_SALARY,MIN(Salary) AS LOW_SALARY FROM Employees;

-- Q3. Count how many employees receive a Bonus.
SELECT COUNT(EmployeeID) FROM Employees WHERE Bonus IS NOT NULL;

-- =====================================================
-- SECTION 3: GROUP BY AND HAVING
-- =====================================================

-- Q4. Display the total number of employees in each department.
SELECT Department,COUNT(EmployeeID) FROM Employees GROUP BY Department;

-- Q5. Find the average salary of employees in each department.
SELECT Department,AVG(Salary) FROM Employees GROUP BY Department;

-- Q6. Display departments having more than two employees.
SELECT Department,COUNT(EmployeeID) FROM Employees GROUP BY Department HAVING COUNT(EmployeeID)>2;

-- =====================================================
-- SECTION 4: ORDER BY AND LIMIT
-- =====================================================

-- Q7. Display the top three highest-paid employees.
SELECT EmployeeName,Salary FROM Employees ORDER BY Salary DESC LIMIT 3;

-- Q8. Display the five employees who joined most recently.
SELECT EmployeeName,JoiningDate FROM Employees ORDER BY JoiningDate DESC LIMIT 5;

-- =====================================================
-- SECTION 5: SQL OPERATORS
-- =====================================================

-- Q9. Find employees who belong to the IT department
-- AND have a salary greater than 40000.
SELECT EmployeeName,Salary FROM Employees WHERE Department="IT" AND Salary > 40000;

-- Q10. Find employees whose Department is either IT, HR or Finance
-- using the IN operator.
SELECT* FROM Employees WHERE Department IN('IT','HR','Finance');

-- Q11. Find employees whose Salary is BETWEEN 35000 AND 50000
-- and whose EmployeeName starts with the letter 'A'.
SELECT EmployeeName,Salary FROM Employees WHERE Salary BETWEEN 35000 AND 50000 
AND EmployeeName LIKE 'A%';

-- =====================================================
-- SECTION 6: CASE STATEMENTS
-- =====================================================

-- Q12. Display EmployeeName, Salary and SalaryCategory.
-- Salary >= 50000: 'High Salary'
-- Salary >= 35000: 'Medium Salary'
-- Otherwise: 'Low Salary'.
SELECT EmployeeName,Salary,
CASE
    WHEN Salary >= 50000 THEN 'High Salary'
    WHEN Salary >= 35000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS SalaryCategory
FROM Employees;

-- Q13. Display EmployeeName, Bonus and BonusStatus.
-- If Bonus is NULL, display 'No Bonus'.
-- Otherwise, display 'Bonus Available'.
SELECT EmployeeName,Bonus,
CASE 
    WHEN Bonus IS NULL THEN 'No Bonus'
    ELSE 'Bonus Available'
END AS BonusStatus
FROM Employees;

-- =====================================================
-- SECTION 7: NULL HANDLING
-- =====================================================

-- Q14. Find employees whose Bonus is NULL.
SELECT EmployeeName,Bonus FROM Employees WHERE Bonus IS NULL;

-- Q15. Display EmployeeName and Bonus.
-- Replace NULL Bonus values with 0 using COALESCE().
SELECT EmployeeName,COALESCE(Bonus,0) FROM Employees;

-- NOTE:- COALESCE() is a SQL function used to handle NULL values.

-- =====================================================
-- SECTION 8: STRING FUNCTIONS
-- =====================================================

-- Q16. Display all EmployeeNames in uppercase.
SELECT UPPER(EmployeeName) FROM Employees;

-- Q17. Display EmployeeName and its length using LENGTH().
SELECT EmployeeName,LENGTH(EmployeeName) AS LEN_EMP FROM Employees;

-- Q18. Display EmployeeName and Department together
-- in a single column using CONCAT().
-- Also remove unnecessary spaces using TRIM().
SELECT TRIM(CONCAT(EmployeeName,' ',Department)) AS EMPName_DEPT FROM Employees ;

-- =====================================================
-- SECTION 9: DATE FUNCTIONS
-- =====================================================

-- Q19. Display the current date and time using NOW().
SELECT NOW();

-- Q20. Display EmployeeName and JoiningDate along with
-- the number of days since joining using DATEDIFF().
SELECT EmployeeName,JoiningDate,DATEDIFF(CURDATE(),JoiningDate) AS NO_OF_Days FROM Employees;

-- Q21. Display EmployeeName and JoiningDate in DD-MM-YYYY
-- format using DATE_FORMAT().
SELECT EmployeeName,DATE_FORMAT(JoiningDate,'%d-%m-%Y') AS DATEFORMAT FROM Employees;

-- '%y' ----> 2 digit number only (22)
-- '%Y' ----> 4 digit number (2022)

-- =====================================================
-- SECTION 10: INDEXES
-- =====================================================

-- Q22. Create an index named idx_department
-- on the Department column.
CREATE INDEX idx_department ON Employees(Department);

-- Q23. Create an index named idx_salary
-- on the Salary column.
CREATE INDEX idx_Salary ON Employees(Salary);

-- Q24. Display all indexes on Employees table
-- and drop the idx_salary index.
SHOW INDEX FROM Employees;

DROP INDEX idx_Salary ON Employees;

-- INDEX SYNTAX
-- 1. Create an Index
-- CREATE INDEX index_name
-- ON table_name (column_name);

-- 2. Create a Unique Index
-- Prevents duplicate values in the indexed column.
-- CREATE UNIQUE INDEX idx_email
-- ON Employees (Email);

-- 3. Create a Composite Index
-- Creates an index on multiple columns.
-- CREATE INDEX idx_dept_salary
-- ON Employees (Department, Salary);

-- 4. Show Indexes
-- SHOW INDEX FROM Employees;

-- 5. Drop an Index
-- DROP INDEX idx_employee_name
-- ON Employees;

-- =====================================================
-- SECTION 11: VIEWS
-- =====================================================

-- Q25. Create a view named IT_Employees that displays
-- EmployeeID, EmployeeName and Salary
-- for employees belonging to the IT department.
CREATE VIEW IT_Employee AS 
SELECT EmployeeID,EmployeeName,Salary 
FROM Employees WHERE Department='IT';

-- Q26. Display all records from the IT_Employees view.
SELECT * FROM IT_Employee; 

-- Q27. Create a view named High_Salary_Employees
-- that displays employees whose Salary is greater than 45000.
-- Display EmployeeName and Salary from this view.
CREATE VIEW High_Salary_Employees AS
SELECT EmployeeName, Salary
FROM Employees
WHERE Salary > 45000;

SELECT EmployeeName,Salary FROM High_Salary_Employees;

-- VIEW SYNTAX
-- 1. Create a View
-- CREATE VIEW view_name AS
-- SELECT column1, column2
-- FROM table_name;

-- 2. Display a View
-- SELECT * FROM Employee_View;

-- 3. Display All Views
-- SHOW FULL TABLES
-- WHERE TABLE_TYPE = 'VIEW';

-- 4. Modify/Update a View Definition
-- CREATE OR REPLACE VIEW view_name AS
-- SELECT column1, column2
-- FROM table_name;

-- 5. Drop a View
-- DROP VIEW view_name;

-- Difference Between VIEW and INDEX ??
-- VIEW = Shows selected data from one or more tables.
-- A virtual table based on an SQL query.

-- INDEX = Helps find data faster.
-- A data structure used to speed up data retrieval.

-- =====================================================
-- SECTION 12: MIXED INTERVIEW PRACTICE
-- =====================================================

-- Q28. Find the department having the highest average salary.
SELECT Department,AVG(Salary) AS AVG_Salary FROM Employees GROUP BY Department ORDER BY AVG_Salary DESC LIMIT 1;

-- Q29. Display EmployeeName, Salary and a new column named TotalEarnings.
-- Calculate TotalEarnings as Salary + Bonus.
-- Handle NULL Bonus values by treating them as 0.
-- Display employees in descending order of TotalEarnings.
SELECT EmployeeName,Salary,Salary+COALESCE(Bonus,0) AS TotalEarnings FROM 
Employees ORDER BY TotalEarnings DESC;

-- Q30. Find the number of employees in each city
-- whose average salary is greater than 35000.
-- Display City, EmployeeCount and AverageSalary.
SELECT City,COUNT(EmployeeID),AVG(Salary) FROM Employees 
GROUP BY City HAVING AVG(Salary) > 35000;

-- =====================================================
-- END OF DAY 06 PRACTICE
-- =====================================================
