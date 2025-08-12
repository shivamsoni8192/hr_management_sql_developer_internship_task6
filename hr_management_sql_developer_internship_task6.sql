
CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    gender ENUM('Male','Female') NOT NULL,
    department_id INT,
    join_date DATE,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Leave_Records (
    leave_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    leave_type VARCHAR(50),
    start_date DATE,
    end_date DATE,
    status ENUM('Approved','Rejected','Pending'),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

CREATE TABLE Performance (
    performance_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    review_year YEAR,
    score INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

CREATE TABLE Training_Programs (
    training_id INT PRIMARY KEY AUTO_INCREMENT,
    training_name VARCHAR(100),
    emp_id INT,
    completion_status ENUM('Completed','In Progress','Not Started'),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

INSERT INTO Departments (department_name) VALUES
('HR'),
('Development'),
('Sales'),
('Support');

INSERT INTO Employees (name, gender, department_id, join_date, salary) VALUES
('Amit Sharma', 'Male', 2, '2020-01-15', 75000),
('Priya Verma', 'Female', 1, '2019-03-10', 65000),
('Rohit Kumar', 'Male', 2, '2021-07-01', 55000),
('Sneha Gupta', 'Female', 3, '2018-06-20', 80000),
('Karan Mehta', 'Male', 4, '2022-02-14', 40000);

INSERT INTO Leave_Records (emp_id, leave_type, start_date, end_date, status) VALUES
(1, 'Sick Leave', '2023-08-01', '2023-08-03', 'Approved'),
(2, 'Annual Leave', '2023-07-10', '2023-07-15', 'Approved'),
(3, 'Sick Leave', '2023-09-05', '2023-09-06', 'Pending'),
(4, 'Annual Leave', '2023-12-01', '2023-12-05', 'Rejected');

INSERT INTO Performance (emp_id, review_year, score) VALUES
(1, 2022, 8),
(1, 2023, 9),
(2, 2022, 7),
(2, 2023, 8),
(3, 2023, 6),
(4, 2023, 9),
(5, 2023, 5);

INSERT INTO Training_Programs (training_name, emp_id, completion_status) VALUES
('Java Advanced', 1, 'Completed'),
('Leadership Skills', 2, 'In Progress'),
('Python Basics', 3, 'Completed'),
('Sales Mastery', 4, 'Completed'),
('Customer Handling', 5, 'Not Started');

-- Subqueries & Nested Queries

-- Scalar Subquery in SELECT: Latest Performance Score of each Employee
SELECT name,
       (SELECT score 
        FROM Performance p 
        WHERE p.emp_id = e.emp_id 
        ORDER BY review_year DESC 
        LIMIT 1) AS latest_score
FROM Employees e;

-- Subquery in WHERE: Employees earning above company average salary
SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- Subquery in FROM (Derived Table): Department-wise Total Salary
SELECT department_name, total_salary
FROM (
    SELECT d.department_name, SUM(e.salary) AS total_salary
    FROM Departments d
    JOIN Employees e ON d.department_id = e.department_id
    GROUP BY d.department_name
) AS dept_salary;

-- Correlated Subquery: Highest Paid Employee in Each Department
SELECT name, department_id, salary
FROM Employees e
WHERE salary = (
    SELECT MAX(salary)
    FROM Employees
    WHERE department_id = e.department_id
);

-- EXISTS Example: Employees who have completed at least one training
SELECT name
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Training_Programs t
    WHERE t.emp_id = e.emp_id 
      AND t.completion_status = 'Completed'
);