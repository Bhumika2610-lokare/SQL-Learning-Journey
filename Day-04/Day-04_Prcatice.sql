-- =====================================================
-- SQL LEARNING JOURNEY
-- DAY 04: SQL JOINS
-- =====================================================

-- SECTION 1: DATABASE SETUP

-- Q1. Create a database named Day04Task.
CREATE DATABASE Day04Task;

-- Q2. Select Day04Task database.
USE Day04Task;

-- Q3. Create a table named Departments with:
-- DepartmentID INT PRIMARY KEY
-- DepartmentName VARCHAR(50)
-- Location VARCHAR(50)

CREATE TABLE Departments(
      DepartmentID INT PRIMARY KEY,
      DepartmentName VARCHAR(50),
      Location VARCHAR(50)
      );

-- Q4. Create a table named Employees with:
-- EmployeeID INT PRIMARY KEY
-- EmployeeName VARCHAR(50)
-- Salary DECIMAL(10,2)
-- DepartmentID INT
-- ManagerID INT
-- Add a FOREIGN KEY on DepartmentID referencing
-- DepartmentID in the Departments table.

CREATE TABLE Employees(
     EmployeeID INT PRIMARY KEY,
     EmployeeName VARCHAR(50),
     Salary DECIMAL(10,2),
     DepartmentID INT,
     ManagerID INT,
     FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
     );
     
-- Q5. Create a table named Projects with:
-- ProjectID INT PRIMARY KEY
-- ProjectName VARCHAR(50)
-- Budget DECIMAL(12,2)

CREATE TABLE Projects(
     ProjectID INT PRIMARY KEY,
     ProjectName VARCHAR(50),
     Budget DECIMAL(12,2)
     );

-- Q6. Create a table named EmployeeProjects with:
-- EmployeeID INT
-- ProjectID INT
-- Add a Composite Primary Key using EmployeeID and ProjectID.
-- Add appropriate Foreign Keys referencing Employees and Projects.

CREATE TABLE EmployeeProjects(
      EmployeeID INT,
      ProjectID INT,
      PRIMARY KEY(EmployeeID,ProjectID),
      FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
      FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID)
      );
      
      

-- SECTION 2: INSERTING DATA

-- Q7. Insert the following records into Departments:
-- (1, 'IT', 'Mumbai')
-- (2, 'HR', 'Pune')
-- (3, 'Finance', 'Delhi')
-- (4, 'Marketing', 'Hyderabad')
-- (5, 'Operations', 'Mumbai')

INSERT INTO Departments VALUES
(1, 'IT', 'Mumbai'),
(2, 'HR', 'Pune'),
(3, 'Finance', 'Delhi'),
(4, 'Marketing', 'Hyderabad'),
(5, 'Operations', 'Mumbai');

-- Q8. Insert the following records into Employees:
-- (101, 'Bhumika', 45000, 1, NULL)
-- (102, 'Rahul', 35000, 1, 101)
-- (103, 'Priya', 40000, 2, 101)
-- (104, 'Akash', 55000, 3, 101)
-- (105, 'Sneha', 30000, 2, 103)
-- (106, 'Karan', 50000, 4, 101)
-- (107, 'Neha', 32000, NULL, 103)

INSERT INTO Employees VALUES
(101, 'Bhumika', 45000, 1, NULL),
(102, 'Rahul', 35000, 1, 101),
(103, 'Priya', 40000, 2, 101),
(104, 'Akash', 55000, 3, 101),
(105, 'Sneha', 30000, 2, 103),
(106, 'Karan', 50000, 4, 101),
(107, 'Neha', 32000, NULL, 103);

-- Q9. Insert the following records into Projects:
-- (201, 'Website Development', 100000)
-- (202, 'Data Analytics', 150000)
-- (203, 'Mobile Application', 200000)
-- (204, 'Cloud Migration', 180000)

INSERT INTO Projects VALUES
(201, 'Website Development', 100000),
(202, 'Data Analytics', 150000),
(203, 'Mobile Application', 200000),
(204, 'Cloud Migration', 180000);


-- Q10. Insert the following records into EmployeeProjects:
-- (101, 201)
-- (101, 202)
-- (102, 201)
-- (103, 202)
-- (104, 203)
-- (106, 204)

INSERT INTO EmployeeProjects VALUES
(101, 201),
(101, 202),
(102, 201),
(103, 202),
(104, 203),
(106, 204);

-- Q11. Display all records from all four tables.
SELECT*FROM Employees;
SELECT*FROM Departments;
SELECT*FROM Projects;
SELECT*FROM EmployeeProjects;


-- SECTION 3: INNER JOIN

-- Q12. Display EmployeeName and DepartmentName
-- for employees who belong to a department.

SELECT e.EmployeeName ,d.DepartmentName FROM Employees as e 
INNER JOIN Departments as d 
ON e.DepartmentID=d.DepartmentID;

-- Q13. Display EmployeeName, Salary and DepartmentName
-- for employees working in the IT department.

SELECT e.EmployeeName,e.Salary,d.DepartmentName FROM Employees as e
JOIN Departments as d 
ON e.DepartmentID=d.DepartmentID
WHERE d.DepartmentName="IT";

-- Q14. Display EmployeeName, DepartmentName and Location
-- for all employees having matching department records.

SELECT e.EmployeeName,d.DepartmentName,d.Location FROM Employees as e
JOIN Departments as d
ON d.DepartmentID=e.DepartmentID;

-- SECTION 4: LEFT JOIN

-- Q15. Display all employees along with their DepartmentName.
-- Include employees who do not belong to any department.

SELECT e.EmployeeName,d.DepartmentName FROM Employees as e
LEFT JOIN Departments as d 
ON d.DepartmentID=e.DepartmentID;

-- Q16. Display all departments and their EmployeeNames.
-- Include departments that do not have any employees.

SELECT d.DepartmentName,e.EmployeeName FROM Departments as d
LEFT JOIN Employees as e
ON d.DepartmentID=e.DepartmentID;


-- Q17. Find employees who are not assigned to any department
-- using LEFT JOIN.

SELECT e.EmployeeName,d.DepartmentName FROM Employees as e
LEFT JOIN Departments as d
ON e.DepartmentID=d.DepartmentID 
WHERE d.DepartmentName IS NULL;


-- SECTION 5: RIGHT JOIN

-- Q18. Display all departments and their employees.
-- Include departments even if they have no employees.

SELECT e.EmployeeName,d.DepartmentName FROM Employees as e
RIGHT JOIN Departments as d
ON e.DepartmentID=d.DepartmentID;

-- Q19. Display all employees and their department details.
-- Include employees even if they do not belong to any department.

SELECT e.EmployeeName,d.DepartmentName FROM Departments as d
RIGHT JOIN Employees as e 
ON e.DepartmentID=d.DepartmentID;

-- SECTION 6: CROSS JOIN

-- Q20. Display every possible combination of Employees and Projects.
SELECT * FROM Employees as e 
CROSS JOIN Projects as p;

-- Q21. Count the total number of combinations generated
-- by CROSS JOIN between Employees and Projects.
SELECT COUNT(*) FROM Employees as e
CROSS JOIN Projects as p;

-- SECTION 7: SELF JOIN

-- Q22. Display each EmployeeName along with their ManagerName.
-- Use SELF JOIN on the Employees table.
SELECT e.EmployeeName,m.EmployeeName AS ManagerName FROM Employees as e
LEFT JOIN Employees as m
ON e.ManagerID=m.EmployeeID;

-- Q23. Display employees who report to Bhumika.
SELECT e.EmployeeName,m.EmployeeName AS Manager_Name FROM Employees as e
JOIN Employees as m
ON e.ManagerID=m.EmployeeID 
WHERE m.EmployeeName='Bhumika';

-- Q24. Display EmployeeName and ManagerName
-- for employees who have an assigned manager.
-- Exclude employees without a manager.
SELECT e.EmployeeName,m.EmployeeName As ManagerName FROM Employees as e
JOIN Employees as m
ON e.ManagerID=m.EmployeeID;

-- Q25. Display EmployeeName and ManagerName
-- for employees who have an assigned manager.
-- Include employees without a manager.
SELECT e.EmployeeName,m.EmployeeName As ManagerName FROM Employees as e
LEFT JOIN Employees as m
ON e.ManagerID=m.EmployeeID;

-- SECTION 8: MULTIPLE TABLE JOINS

-- Q26. Display EmployeeName, DepartmentName and ProjectName
-- for employees assigned to projects.
SELECT e.EmployeeName,d.DepartmentName,p.ProjectName FROM Employees as e
JOIN Departments as d 
ON e.DepartmentID=d.DepartmentID
JOIN EmployeeProjects as ep
ON e.EmployeeID=ep.EmployeeID
JOIN Projects as p
ON ep.ProjectID=p.ProjectID;

-- Q27. Display EmployeeName, DepartmentName, ProjectName
-- and Project Budget using multiple JOINs.
SELECT e.EmployeeName,d.DepartmentName,p.ProjectName,p.Budget 
FROM Employees as e JOIN Departments as d
ON e.DepartmentID=d.DepartmentID
JOIN EmployeeProjects as ep
ON e.EmployeeID=ep.EmployeeID
JOIN Projects as p
ON ep.ProjectID=p.ProjectID;

-- Q28. Display all employees, their departments and projects.
-- Include employees who are not assigned to any project.
SELECT e.EmployeeName,d.DepartmentName,p.ProjectName FROM Employees as e
LEFT JOIN Departments as d 
ON e.DepartmentID=d.DepartmentID
LEFT JOIN EmployeeProjects as ep
ON e.EmployeeID=ep.EmployeeID
LEFT JOIN Projects as p
ON p.ProjectID=ep.ProjectID;

-- SECTION 9: TABLE ALIASES

-- Q29. Write an INNER JOIN query using table aliases
-- to display EmployeeName and DepartmentName.
SELECT e.EmployeeName,d.DepartmentName FROM Employees as e
INNER JOIN Departments as d
ON e.DepartmentID=d.DepartmentID;

-- Q30. Write a query using aliases to display:
-- EmployeeName, ManagerName and DepartmentName.
SELECT e.EmployeeName,m.EmployeeName AS ManagerName,d.DepartmentName FROM Employees as e
JOIN Employees as m
ON e.ManagerID=m.EmployeeID
JOIN Departments as d
ON e.DepartmentID=d.DepartmentID;

-- =====================================================
-- END OF DAY 04 PRACTICE
-- =====================================================
