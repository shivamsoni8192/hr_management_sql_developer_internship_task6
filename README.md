HR Management System – SQL Developer Internship (Task 6)

This project is part of my SQL Developer Internship under Elevate Labs, Ministry of MSME, Govt. of India.
Task 6 focuses on Subqueries & Nested Queries in MySQL using a real-world HR Management System.

📌 Objective

Implement scalar, correlated, and nested subqueries.

Use subqueries in:

SELECT

WHERE

FROM clauses.


Apply subqueries in realistic HR use cases.


🛠 Tools Used

MySQL Workbench – For database design & execution.

GitHub – For version control and submission.

📂 Project Structure

hr_management_sql_developer_internship_task6.sql – Main SQL script


🗄 Database Schema

Tables:

1. Departments – Stores department details.


2. Employees – Stores employee information.


3. Leave_Records – Tracks leaves.


4. Performance – Stores yearly performance scores.


5. Training_Programs – Tracks employee training status.


💡 Features Implemented

Scalar subquery in SELECT – Latest performance score of each employee.

Subquery in WHERE – Employees with salary above average.

Derived table in FROM – Department-wise salary totals.

Correlated subquery – Highest-paid employee per department.

EXISTS subquery – Employees who completed at least one training.


📜 Example Queries

Scalar Subquery in SELECT

SELECT name,
       (SELECT score 
        FROM Performance p 
        WHERE p.emp_id = e.emp_id 
        ORDER BY review_year DESC 
        LIMIT 1) AS latest_score
FROM Employees e;

Subquery in WHERE

SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

Derived Table in FROM

SELECT department_name, total_salary
FROM (
    SELECT d.department_name, SUM(e.salary) AS total_salary
    FROM Departments d
    JOIN Employees e ON d.department_id = e.department_id
    GROUP BY d.department_name
) AS dept_salary;

Correlated Subquery

SELECT name, department_id, salary
FROM Employees e
WHERE salary = (
    SELECT MAX(salary)
    FROM Employees
    WHERE department_id = e.department_id
);

EXISTS Subquery

SELECT name
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Training_Programs t
    WHERE t.emp_id = e.emp_id 
      AND t.completion_status = 'Completed'
);


📈 Expected Outcome

Better understanding of advanced SQL queries.

Ability to handle complex business logic using subqueries.

📎 Submission Info

Internship: SQL Developer Internship – Elevate Labs

Task: 6 (Subqueries & Nested Queries)

Database: hr_management

File:[ hr_management_sql_developer_internship_task6.sql](https://github.com/shivamsoni8192/hr_management_sql_developer_internship_task6)
