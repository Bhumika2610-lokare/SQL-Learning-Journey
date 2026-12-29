-- =====================================================
-- SQL LEARNING JOURNEY
-- DAY 05: SQL SUBQUERIES
-- =====================================================

USE Day04Task;

-- SECTION 1: BASIC SUBQUERIES
-- Focus: Single-Row, Scalar and Comparison Operators

-- Q1. Find employees earning more than the average salary of all employees.
SELECT AVG(Salary) FROM Employees;

SELECT EmployeeName,Salary FROM Employees WHERE Salary > (SELECT
AVG(Salary) FROM Employees);

-- Q2. Find employees earning less than the average salary.
SELECT EmployeeName,Salary FROM Employees WHERE Salary < (SELECT
AVG(Salary) FROM Employees);

-- Q3. Find the employee(s) receiving the highest salary.
SELECT MAX(Salary) FROM Employees;

SELECT EmployeeName, Salary FROM Employees WHERE Salary = (SELECT 
MAX(Salary) FROM Employees);

-- Q4. Find the employee(s) receiving the lowest salary.
SELECT MIN(Salary) FROM Employees;

SELECT EmployeeName, Salary FROM Employees WHERE Salary = (SELECT 
MIN(Salary) FROM Employees);

-- Q5. Find employees earning more than employee named 'Bhumika'.
SELECT Salary FROM Employees WHERE EmployeeName='Bhumika';

SELECT EmployeeName,Salary FROM Employees WHERE Salary > (SELECT
Salary FROM Employees WHERE EmployeeName='Bhumika');

-- SECTION 2: MULTIPLE-ROW SUBQUERIES
-- Focus: IN, NOT IN, ANY and ALL Operators

-- Q6. Find employees who belong to departments located in Mumbai using IN.
SELECT EmployeeName,DepartmentID FROM Employees WHERE DepartmentID IN (SELECT
DepartmentID FROM Departments WHERE Location='Mumbai');

-- Q7. Find employees earning more than ANY employee in the HR department.
SELECT EmployeeName,Salary,DepartmentID FROM Employees WHERE Salary > ANY(SELECT
Salary From Employees WHERE DepartmentID = (SELECT DepartmentID FROM Departments 
WHERE DepartmentName='HR'));

-- ANY Subquery Syntax
-- SELECT column_name
-- FROM table_name
-- WHERE column_name comparison_operator ANY
-- (
--    SELECT column_name
--    FROM table_name
--    WHERE condition
-- );

-- Mistake I Faced
-- 1. Initially, I selected DepartmentID in the subquery instead of Salary.
-- 2. I was comparing employee Salary with HR's DepartmentID, which was logically incorrect.
-- 3. I understood that the subquery must return the same type of value that I want to compare.
-- 4. I corrected the query using nested subqueries without using JOIN.
-- ANY – Small Definition
-- ANY is used with comparison operators to compare a value with the values returned by a subquery. At least one comparison must be TRUE.

-- Q8. Find employees earning more than ALL employees in the HR department.
SELECT EmployeeName,Salary,DepartmentID FROM Employees WHERE Salary > ALL
(SELECT Salary FROM Employees WHERE DepartmentID = (SELECT DepartmentID FROM
Departments WHERE DepartmentName='HR'));

-- ALL Subquery Syntax
-- SELECT column_name
-- FROM table_name
-- WHERE column_name comparison_operator ALL
-- (
--    SELECT column_name
--    FROM table_name
--    WHERE condition
-- );

-- Q9. Find employees earning less than ANY employee in the IT department.
SELECT EmployeeName,Salary,DepartmentID FROM Employees WHERE Salary < ANY (
SELECT Salary FROM Employees WHERE DepartmentID = (SELECT DepartmentID FROM Departments 
WHERE DepartmentName='IT'));

-- Q10. Find employees earning less than ALL employees in the IT department.
SELECT EmployeeName,Salary,DepartmentID FROM Employees WHERE Salary < ALL (
SELECT Salary FROM Employees WHERE DepartmentID = (SELECT DepartmentID FROM Departments 
WHERE DepartmentName='IT'));

-- SECTION 3: EXISTS AND NOT EXISTS
-- Focus: Checking the Existence of Records

-- Q11. Find departments that have at least one employee using EXISTS.
SELECT DepartmentName,DepartmentID FROM Departments WHERE EXISTS (SELECT* FROM 
Employees WHERE Employees.DepartmentID=Departments.DepartmentID);

-- Q12. Find departments that do not have any employees using NOT EXISTS.
SELECT DepartmentName,DepartmentID FROM Departments WHERE NOT EXISTS (SELECT*
FROM Employees WHERE Employees.DepartmentID=Departments.DepartmentID);

-- Q13. Find employees whose DepartmentID exists in the Departments table using EXISTS.
SELECT EmployeeName,DepartmentID FROM Employees WHERE EXISTS (SELECT * FROM
Departments WHERE Departments.DepartmentID=Employees.DepartmentID);

-- Q14. Find employees who are not assigned to any department using NOT EXISTS.
SELECT EmployeeName,DepartmentID FROM Employees WHERE NOT EXISTS (SELECT * FROM
Departments WHERE Departments.DepartmentID=Employees.DepartmentID);

-- SECTION 4: CORRELATED SUBQUERIES
-- Focus: Subqueries Depending on Outer Queries

-- Q15. Find employees earning more than the average salary of their department.
SELECT E1.EmployeeName,E1.Salary,E1.DepartmentID FROM Employees AS E1 WHERE E1.Salary > (SELECT AVG(E2.salary) FROM 
Employees AS E2 WHERE E1.DepartmentID=E2.DepartmentID);

-- Q16. Find employees earning less than the average salary of their department.
SELECT AVG(Salary) FROM Employees;

SELECT E1.EmployeeName,E1.Salary,E1.DepartmentID FROM Employees AS E1 WHERE E1.Salary < (SELECT AVG(E2.salary) FROM 
Employees AS E2 WHERE E1.DepartmentID=E2.DepartmentID);

-- Q17. Find the highest-paid employee in each department.
SELECT E1.EmployeeName,E1.Salary,E1.DepartmentID FROM Employees AS E1 WHERE E1.Salary = (SELECT MAX(E2.salary) FROM 
Employees AS E2 WHERE E1.DepartmentID=E2.DepartmentID GROUP BY E2.DepartmentID);

-- Q18. Find the lowest-paid employee in each department.
SELECT E1.EmployeeName,E1.Salary,E1.DepartmentID FROM Employees AS E1 WHERE E1.Salary =
(SELECT MIN(E2.Salary) FROM Employees AS E2 WHERE E1.DepartmentID=E2.DepartmentID
GROUP BY E2.DepartmentID);

-- SECTION 5: NESTED SUBQUERIES AND AGGREGATE FUNCTIONS
-- Focus: MAX, MIN, AVG and COUNT

-- Q19. Find the department having the highest average employee salary.
SELECT D1.DepartmentName, D1.DepartmentID FROM Departments AS D1 WHERE D1.DepartmentID = (SELECT E1.DepartmentID
FROM Employees AS E1 GROUP BY E1.DepartmentID ORDER BY AVG(E1.Salary) DESC LIMIT 1);

-- Q20. Find departments having more than one employee using COUNT.
SELECT D1.DepartmentID,D1.DepartmentName FROM Departments AS D1 WHERE D1.DepartmentID IN (SELECT E1.DepartmentID 
FROM Employees AS E1 GROUP BY E1.DepartmentID 
HAVING COUNT(E1.EmployeeID) > 1);

-- Q21. Find employees working in the department having the highest average salary.
SELECT E1.EmployeeID,E1.EmployeeName FROM Employees AS E1 WHERE E1.DepartmentID = (SELECT E2.DepartmentID FROM Employees AS E2 
GROUP BY E2.DepartmentID ORDER BY AVG(E2.Salary) DESC LIMIT 1);

-- Q22. Find employees earning more than the company's average salary.
SELECT E1.EmployeeID,E1.EmployeeName,E1.Salary FROM Employees AS E1 
WHERE E1.Salary > (SELECT AVG(E3.Salary) FROM Employees AS E3);

-- SECTION 6: SQL INTERVIEW PRACTICE
-- Focus: Applying Subqueries to Interview Questions

-- Q23. Find the second-highest salary without using LIMIT.
SELECT MAX(E1.Salary) FROM Employees AS E1 WHERE E1.Salary < (SELECT
MAX(E2.Salary) FROM Employees AS E2);

SELECT MAX(Salary) FROM Employees;

-- Q24. Find employees earning more than the second-highest salary.
SELECT E1.EmployeeID,E1.EmployeeName,E1.Salary FROM Employees AS E1 WHERE E1.Salary = (SELECT E2.Salary FROM
Employees AS E2 ORDER BY E2.Salary DESC LIMIT 1 OFFSET 2);

SELECT Salary FROM Employees ORDER BY Salary DESC;

-- =====================================================
-- END OF DAY 05 SUBQUERIES PRACTICE
-- =====================================================
