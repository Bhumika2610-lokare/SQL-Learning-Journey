# SQL Learning Journey 🚀

Welcome to my SQL Learning Repository!

I am learning SQL to strengthen my database management and data-handling skills as part of my journey towards becoming a Data Engineer. This repository documents my daily learning progress, concepts, practical exercises and SQL queries through hands-on practice.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## 📚 Learning Progress

### Day 07 – SQL Window Functions (Part 2: Advanced)

**Topics Covered:**

1. **LAG()**
   - Retrieves a value from a previous row without using a self-join.
   - Example: Comparing an employee's salary with the previous employee's salary.

2. **LEAD()**
   - Retrieves a value from the next row.
   - Example: Comparing current month's sales with next month's sales.

3. **FIRST_VALUE()**
   - Returns the first value from the specified window frame.
   - Example: Finding the lowest salary in each department when ordered ascending.

4. **LAST_VALUE()**
   - Returns the last value from the specified window frame.
   - Requires understanding window frames to get the expected result.
   - Example: Finding the highest salary in each department when ordered ascending.

5. **Running Total**
   - Calculates a cumulative total row by row.
   - Uses SUM() with OVER() and ORDER BY.

6. **Top N Records Using Window Functions**
   - Retrieves the top N records within each group.
   - Example: Finding the top 3 highest-paid employees in every department.

7. **Finding and Removing Duplicate Records**
   - Identifies duplicate records using ROW_NUMBER().
   - Helps retain one record and identify additional duplicate rows.

8. **CTEs and Subqueries with Window Functions**
    - Uses Common Table Expressions and subqueries to filter window function results.
    - Example: Finding employees with the second-highest salary in each department.

**Concepts Learned:**

- Comparing current, previous and next row values using LAG() and LEAD().
- Retrieving first and last values using FIRST_VALUE() and LAST_VALUE().
- Calculating running totals and moving averages.
- Finding top N records within each group.
- Identifying duplicate records using ROW_NUMBER().
- Combining window functions with CTEs and subqueries.

**Exercise and Practice Questions**

- Compared employee salaries with previous and next employees.
- Calculated running totals of employee salaries.
- Calculated moving averages using window frames.
- Found the first and last salary in each department.
- Identified duplicate records using ROW_NUMBER().
- Retrieved the latest record for each customer.
- Compared monthly sales with the previous month's sales.
- Retrieved the top 3 highest-paid employees in each department.
- Found employees earning the second-highest salary in each department.
- Used CTEs and subqueries to filter window function results.

## 📂 Repository Structure

```text
SQL-Learning-Journey/
│
├── README.md
├── Day-01/
│   └── Day-01_Practice.sql
├── Day-02/
│   └── Day-02_Practice.sql
├── Day-03/
│   └── Day-03_Practice.sql
├── Day-04/
│   └── Day-04_Practice.sql
├── Day-05/
│   └── Day-05_Subqueries.sql
├── Day-06/
│   └── Day-06_Practice.sql
└── Day-07/
    └── Day-07_Part-2_Advanced_Window_Functions.sql
```

## 🎯 Learning Goals

- Master advanced SQL window functions.
- Solve analytical SQL problems.
- Perform row-to-row comparisons.
- Understand cumulative and moving calculations.
- Solve real-world business and data analysis problems.
- Strengthen SQL interview preparation for Data Analyst and Data Engineer roles.
