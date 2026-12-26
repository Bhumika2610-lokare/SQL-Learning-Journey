-- =====================================================
-- SQL LEARNING JOURNEY
-- DAY 03: CONSTRAINTS AND KEYS
-- =====================================================


-- SECTION 1: PRIMARY KEY

-- Q1. Create a database named Day03Task.
CREATE DATABASE Day03Task;

-- Q2. Select Day03Task database for further operations.
USE Day03Task;

-- Q3. Create a table named Students with the following columns:
-- StudentID INT PRIMARY KEY
-- StudentName VARCHAR(50)
-- Course VARCHAR(50)
-- Marks DECIMAL(5,2)

CREATE TABLE Students(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Course VARCHAR(50),
    Marks DECIMAL(5,2)
);

-- Q4. Insert five student records into Students.
INSERT INTO Students VALUES
(1, 'Arya', 'DSDA', 9.85),
(2, 'Akash', 'BSC IT', 7.80),
(3, 'Gautam', 'BSC CS', 8.00),
(4, 'Neha', 'AI/ML', 9.00),
(5, 'Sneha', 'Cyber Security', 7.56);

-- Q5. Display all records from Students.
SELECT* FROM Students;

-- Q6. Try inserting another student record with an existing StudentID.
-- Observe what happens when you insert a duplicate Primary Key.
INSERT INTO Students VALUES
(2,"Sakshi","DSDA",7.5);

-- Duplicate entry '2' for key 'students.PRIMARY'.
-- A Primary Key cannot contain duplicate values.


-- SECTION 2: UNIQUE AND NOT NULL CONSTRAINTS

-- Q7. Create a table named Employees with the following columns:
-- EmployeeID INT PRIMARY KEY
-- EmployeeName VARCHAR(50) NOT NULL
-- Email VARCHAR(100) UNIQUE
-- Phone VARCHAR(15) UNIQUE
-- Department VARCHAR(50)

CREATE TABLE Employees(
      EmployeeID INT PRIMARY KEY,
      EmployeeName VARCHAR(50) NOT NULL,
      Email VARCHAR(100) UNIQUE,
      Phone VARCHAR(15) UNIQUE,
      Department VARCHAR(50)
      );

-- Q8. Insert five employee records into Employees.
INSERT INTO Employees VALUES
(101, 'Bhumika', 'bhumika@gmail.com', '9876543210', 'Data Science'),
(102, 'Rahul', 'rahul@gmail.com', '9876543211', 'IT'),
(103, 'Priya', 'priya@gmail.com', '9876543212', 'HR'),
(104, 'Akash', 'akash@gmail.com', '9876543213', 'Finance'),
(105, 'Sneha', 'sneha@gmail.com', '9876543214', 'Marketing');

-- Q9. Try inserting an employee with an existing Email.
-- Observe the behaviour of the UNIQUE constraint.
INSERT INTO Employees VALUES
(106,'Neha','sneha@gmail.com','9872433609','HR');

-- ERROR 1062: Duplicate entry for the Email UNIQUE constraint.
-- Email must contain unique values.

-- Q10. Try inserting an employee without providing EmployeeName.
-- Observe the behaviour of the NOT NULL constraint.
INSERT INTO Employees VALUES
(107,NULL,'abc@gmail.com','9856723450','Data Engineer');

-- Column 'EmployeeName' cannot be null.
-- EmployeeName has a NOT NULL constraint.


-- SECTION 3: CHECK AND DEFAULT CONSTRAINTS

-- Q11. Create a table named Products with the following columns:
-- ProductID INT PRIMARY KEY
-- ProductName VARCHAR(50) NOT NULL
-- Price DECIMAL(10,2) CHECK (Price > 0)
-- Quantity INT CHECK (Quantity >= 0)
-- Status VARCHAR(20) DEFAULT 'Available'

CREATE TABLE Products(
	ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) CHECK(Price >0),
    Quantity INT CHECK(Quantity>=0),
    Status VARCHAR(20) DEFAULT 'Available'
    );

-- Q12. Insert five valid product records into Products.
INSERT INTO Products VALUES
(101, 'Laptop', 55000.00, 10, 'Available'),
(102, 'Keyboard', 1200.00, 25, 'Available'),
(103, 'Mouse', 650.00, 30, 'Available'),
(104, 'Monitor', 12500.00, 8, 'Available'),
(105, 'Headphones', 1800.00, 15, 'Out of Stock');

-- Q13. Insert a product with a negative Price.
-- Observe the behaviour of the CHECK constraint.
INSERT INTO Products VALUES
(106,'IPhone',-50000,10,'Out of Stock');

-- CHECK constraint
-- Price must be greater than 0.

-- Q14. Insert a product without providing Status.
-- Check whether the DEFAULT value is automatically assigned.
INSERT INTO Products (ProductID,ProductName,Price,Quantity) VALUES (107,'Samsung',50000,5);

-- Q15. Display all records from Products.
SELECT* FROM Products;

-- SECTION 4: FOREIGN KEY

-- Q16. Create a table named Departments with the following columns:
-- DepartmentID INT PRIMARY KEY
-- DepartmentName VARCHAR(50) UNIQUE
-- Location VARCHAR(50)

CREATE TABLE Departments(
      DepartmentID INT PRIMARY KEY,
      DepartmentName VARCHAR(50) UNIQUE,
      Location VARCHAR(50)
      );

-- Q17. Insert four department records into Departments.

INSERT INTO Departments VALUES
(101, 'HR', 'Mumbai'),
(102, 'IT', 'Pune'),
(103, 'Finance', 'Delhi'),
(104, 'Marketing', 'Bangalore');

-- Q18. Create a table named Staff with the following columns:
-- StaffID INT PRIMARY KEY
-- StaffName VARCHAR(50) NOT NULL
-- DepartmentID INT
-- Salary DECIMAL(10,2)
-- Add a FOREIGN KEY on DepartmentID referencing
-- DepartmentID in the Departments table.

CREATE TABLE Staff(
      StaffID INT PRIMARY KEY,
      StaffName VARCHAR(50) NOT NULL,
      DepartmentID INT,
      Salary DECIMAL(10,2),
      FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
      );

-- Q19. Insert five staff records into Staff using valid DepartmentIDs.

INSERT INTO Staff VALUES
(1, 'Rahul Sharma', 101, 35000.00),
(2, 'Priya Patil', 102, 45000.00),
(3, 'Amit Verma', 103, 50000.00),
(4, 'Sneha Joshi', 104, 40000.00),
(5, 'Rohan Mehta', 102, 55000.00);

-- Q20. Try inserting a staff record with a DepartmentID
-- that does not exist in the Departments table.
-- Observe the behaviour of the FOREIGN KEY constraint.

INSERT INTO Staff VALUES
(6,'Bhumika',105,35000.00);	

-- Cannot add or update a child row.
-- DepartmentID 105 does not exist in the Departments table.
-- FOREIGN KEY constraint prevents invalid references.

-- SECTION 5: INDEX AND COMPOSITE KEY

-- Q21. Create an INDEX on the Salary column of the Staff table.
CREATE INDEX idx_Salary on Staff(Salary);

-- Q22. Display all indexes available on the Staff table
-- using the appropriate MySQL command.

SHOW INDEX FROM Staff;

-- Q23. Create a table named Enrollments with the following columns:
-- StudentID INT
-- CourseID INT
-- EnrollmentDate DATE
-- Marks DECIMAL(5,2)
-- Set a COMPOSITE PRIMARY KEY using StudentID and CourseID.

CREATE TABLE Enrollments(
     StudentID INT,
     CourseID INT,
     EnrollmentDate DATE,
     Marks DECIMAL(5,2),
     PRIMARY KEY(StudentID,CourseID)
     );

-- Q24. Insert five enrollment records into Enrollments.
-- Make sure the combination of StudentID and CourseID is unique.

INSERT INTO Enrollments VALUES
(1,101,'2026-01-10',75.00),
(2,101,'2026-01-11',85.00),
(3,102,'2026-01-12',97.00),
(4,103,'2026-01-13',76.00),
(5,102,'2026-01-14',87.00);

-- Q25. Try inserting a record with an existing combination
-- of StudentID and CourseID.
-- Observe what happens when a duplicate Composite Key is inserted.
INSERT INTO Enrollments VALUES
(1,101,'2026-01-15',85.00);

-- Duplicate entry '1-101' for key 'enrollments.PRIMARY'.
-- Combination of StudentID and CourseID must be unique.

-- =====================================================
-- END OF DAY 03 PRACTICE
-- =====================================================
