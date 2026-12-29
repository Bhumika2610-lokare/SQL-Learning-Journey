# SQL Learning Journey 🚀

Welcome to my SQL Learning Repository!

I am learning SQL to strengthen my database management and data-handling skills as part of my journey towards becoming a Data Engineer. This repository documents my daily learning progress, concepts, practical exercises and SQL queries through hands-on practice.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## 📚 Learning Progress

### Day 07 – SQL Window Functions (Part 1: Basic to Intermediate)

**Topics Covered:**

1. **Introduction to Window Functions**
   - Perform calculations across related rows without combining them into a single row.
   - Preserve individual records unlike GROUP BY.
   - Use the `OVER()` clause.

2. **OVER() Clause**
   - Defines the window of rows on which a function operates.
   - Used with PARTITION BY and ORDER BY.

3. **PARTITION BY**
   - Divides records into separate groups.
   - Performs calculations independently within each partition.
   - Example: Calculating department-wise average salary.

4. **ORDER BY in Window Functions**
   - Defines the order of rows within a window.
   - Used for ranking and analytical calculations.

5. **ROW_NUMBER()**
   - Assigns a unique sequential number to each row.
   - Example: Finding the highest-paid employee in each department.

6. **RANK()**
   - Assigns the same rank to tied values and skips subsequent ranks.
   - Example: Ranking employees based on salary.

7. **DENSE_RANK()**
   - Assigns the same rank to tied values without skipping ranks.
   - Example: Finding the second-highest distinct salary.

8. **Difference Between ROW_NUMBER(), RANK() and DENSE_RANK()**
   - ROW_NUMBER(): Unique sequential number.
   - RANK(): Same rank for ties, skips subsequent ranks.
   - DENSE_RANK(): Same rank for ties, does not skip ranks.

9. **Aggregate Window Functions**
   - Perform calculations while preserving individual rows.
   - SUM() OVER()
   - AVG() OVER()
   - COUNT() OVER()
   - MIN() OVER()
   - MAX() OVER()

**Concepts Learned:**

- Understanding window functions and their differences from GROUP BY.
- Using OVER() and PARTITION BY.
- Sorting records using ORDER BY inside OVER().
- Ranking records using ROW_NUMBER(), RANK() and DENSE_RANK().
- Performing aggregate calculations using window functions.
- Calculating department-wise salary totals and averages.

**Exercise and Practice Questions**

- Ranked employees based on their salaries.
- Found the highest-paid employee in each department.
- Found the second-highest salary using DENSE_RANK().
- Retrieved the top 3 highest-paid employees in each department.
- Compared ROW_NUMBER(), RANK() and DENSE_RANK().
- Calculated department-wise total and average salaries.
- Used COUNT(), MIN() and MAX() with window functions.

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
    └── Day-07_Part-1_Basic_Window_Functions.sql
    
```

## 🎯 Learning Goals

- Understand the fundamentals of window functions.
- Master ranking functions frequently asked in interviews.
- Perform partition-based calculations.
- Strengthen SQL query-writing skills.
- Build a foundation for advanced analytical SQL queries.
