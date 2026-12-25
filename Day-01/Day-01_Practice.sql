-- =====================================================
-- SQL LEARNING JOURNEY
-- DAY 01: DATABASE AND TABLE OPERATIONS
-- =====================================================


-- SECTION 1: DATABASE CREATION

-- Q1. Create a database named CompanyDB.
CREATE DATABASE CompanyDB;

-- Q2. Display all available databases.
SHOW DATABASES;

-- Q3. Create another database named StudentDB.
CREATE DATABASE StudentDB;

-- Q4. Select CompanyDB for further operations.
USE CompanyDB;

-- SECTION 2: TABLE CREATION

-- Q5. Create a table named Employees with the following columns:
-- EmployeeID INT
-- EmployeeName VARCHAR(50)
-- Age INT
-- Department VARCHAR(50)
-- Salary DECIMAL(10,2)

CREATE TABLE Employees(
     EmployeeID INT,
     EmployeeName VARCHAR(50),
     Age INT,
     Department VARCHAR(50),
     Salary DECIMAL(10,2)
     );

-- Q6. Display the structure of the Employees table.
DESC Employees;

-- Q7. Create a table named Departments with:
-- DepartmentID INT
-- DepartmentName VARCHAR(50)
-- Location VARCHAR(50)

CREATE TABLE Departments(
     DepartmentID INT,
     DepartmentName VARCHAR(50),
     Location VARCHAR(50)
     );

-- Q8. Display all tables available in CompanyDB.
SHOW TABLES;

-- SECTION 3: INSERTING DATA

-- Q9. Insert one employee record into Employees.
INSERT INTO Employees VALUES(1,"Bhumika",21,"Data Science",40000);

-- Q10. Insert four employee records into Employees.
INSERT INTO Employees VALUES
(2,"John",25,"Software Developer",30000),
(3,"Kartik",23,"Data Engineer",50000),
(4,"Sahil",26,"Operations Executive",40000),
(5,"Sharavni",24,"HR",35000);

-- Q11. Insert three department records into Departments.
INSERT INTO Departments VALUES
(1,"Software Developer","Mumbai"),
(2,"Data Engineer","Hyderabad"),
(3,"Data Science","Pune"),
(4,"Operations Executive","Pune"),
(5,"HR","Mumbai");

-- Q12. Display all records from Employees.
SELECT* FROM Employees;

-- Q13. Display all records from Departments.
SELECT* FROM Departments;

-- SECTION 4: PRACTICAL EXERCISES

-- Q14. Create a database named PracticeDB.
CREATE DATABASE PracticeDB;

-- Q15. Create a table named Student with:
-- StudentID INT
-- StudentName VARCHAR(50)
-- Course VARCHAR(50)
-- Marks DECIMAL(5,2)

CREATE TABLE Student(
     StudentID INT,
     StudentName VARCHAR(50),
     Course VARCHAR(50),
     Marks DECIMAL(5,2)
     );

-- Q16. Insert five student records into Student.
INSERT INTO Student VALUES
(1, 'Arya', 'DSDA', 9.85),
(2, 'Akash', 'BSC IT', 7.80),
(3, 'Gautam', 'BSC CS', 8.00),
(4, 'Neha', 'AI/ML', 9.00),
(5, 'Sneha', 'CyberSecurity', 7.56);

-- Q17. Display all student records.
SELECT* FROM Student;

-- Q18. Create another table named Courses.
CREATE TABLE Courses(
    CourseID INT,
    CourseName VARCHAR(50)
    );

-- Q19. Display the structure of the Courses table.
DESC Courses;

-- SECTION 5: DROP OPERATIONS

-- Q20. Drop the Courses table.
DROP TABLE Courses;

-- Q21. Drop the Student table.
DROP TABLE Student;


-- Q22. Drop the PracticeDB database.
DROP DATABASE PracticeDB;

-- Q23. Drop the StudentDB database.
DROP DATABASE StudentDB;


-- =====================================================
-- END OF DAY 01 PRACTICE
-- =====================================================
