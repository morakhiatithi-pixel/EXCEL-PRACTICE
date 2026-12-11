CREATE DATABASE SQLInterviewPractice;

USE SQLInterviewPractice;

CREATE TABLE Employees (
    emp_id      INT PRIMARY KEY,
    emp_name    VARCHAR(50) NOT NULL,
    department  VARCHAR(50) NOT NULL,
    salary      DECIMAL(12,2) NOT NULL,
    hire_date   DATE NOT NULL
);

CREATE TABLE Sales (
    sale_id      INT PRIMARY KEY,
    employee_id  INT NOT NULL,
    sale_date    DATE NOT NULL,
    amount       DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES Employees(emp_id)
);

CREATE TABLE Customers (
    customer_id    INT PRIMARY KEY,
    customer_name  VARCHAR(50) NOT NULL,
    city           VARCHAR(50) NOT NULL
);

CREATE TABLE Orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT NOT NULL,
    order_date   DATE NOT NULL,
    amount       DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


INSERT INTO Employees (emp_id, emp_name, department, salary, hire_date)
VALUES
(1, 'Alice',   'IT',      90000, '2021-01-10'),
(2, 'Bob',     'HR',      60000, '2022-03-15'),
(3, 'Charlie', 'IT',     100000, '2020-05-20'),
(4, 'David',   'HR',      75000, '2021-07-01'),
(5, 'Emma',    'Finance', 85000, '2023-01-05'),
(6, 'Frank',   'IT',      90000, '2022-08-12'),
(7, 'Grace',   'Finance', 95000, '2020-11-11'),
(8, 'Henry',   'HR',      60000, '2023-06-20');

INSERT INTO Sales (sale_id, employee_id, sale_date, amount)
VALUES
(1, 1, '2024-01-01', 1000),
(2, 2, '2024-01-02', 1500),
(3, 1, '2024-01-03', 2000),
(4, 3, '2024-01-04', 3000),
(5, 2, '2024-01-05', 2500),
(6, 1, '2024-01-06', 1200),
(7, 3, '2024-01-07', 3500),
(8, 1, '2024-02-01', 1000),
(9, 2, '2024-02-02', 1500),
(10, 1, '2024-02-03', 2000),
(11, 3, '2024-02-04', 3000),
(12, 2, '2024-02-05', 2500),
(13, 1, '2024-02-06', 1200),
(14, 3, '2024-02-07', 3500),
(15, 1, '2024-03-01', 1000),
(16, 2, '2024-03-02', 1500),
(17, 1, '2024-03-03', 2000),
(18, 3, '2024-03-04', 3000),
(19, 2, '2024-03-05', 2500),
(20, 1, '2024-03-06', 1200),
(21, 3, '2024-03-07', 3500);

INSERT INTO Customers (customer_id, customer_name, city)
VALUES
(1, 'John',  'Ahmedabad'),
(2, 'Sarah', 'Mumbai'),
(3, 'Mike',  'Delhi'),
(4, 'Lisa',  'Ahmedabad');

INSERT INTO Orders (order_id, customer_id, order_date, amount)
VALUES
(101, 1, '2024-01-01', 500),
(102, 2, '2024-01-02', 1000),
(103, 1, '2024-01-05', 700),
(104, 3, '2024-01-06', 300),
(105, 2, '2024-01-10', 1200),
(106, 4, '2024-01-12', 900),
(107, 1, '2024-01-02', 500),
(108, 2, '2024-02-02', 1000),
(109, 1, '2024-02-05', 700),
(110, 3, '2024-02-06', 300),
(111, 2, '2024-02-10', 1200),
(112, 4, '2024-02-12', 900),
(113, 1, '2024-03-01', 500),
(114, 2, '2024-03-02', 1000),
(115, 1, '2024-03-05', 700),
(116, 3, '2024-03-06', 300),
(117, 2, '2024-03-10', 1200),
(118, 4, '2024-03-12', 900);

-- 1. Find the second-highest distinct salary.
With SalaryRanks AS (
Select salary,
Dense_Rank() Over (Order by salary Desc) AS salary_rank
From Employees
)
Select Distinct salary
From SalaryRanks
Where Salary_rank = 2;


-- 2. Find the third-highest distinct salary.
With SalaryRanks AS (
Select Salary,
Dense_Rank() Over (Order by salary Desc) AS salary_rank
From Employees
)
Select Distinct salary
From SalaryRanks
Where salary_rank = 3;


-- 3. Find the highest salary in each department.
With DepartmentRanks AS (
Select *,
Dense_rank() Over (Partition by department Order by salary desc) as salary_rank
from Employees
)
Select emp_id, emp_name, department, salary
FROM DepartmentRanks
WHERE salary_rank = 1


-- 4. Find the top 3 highest-paid employees in each department.
With EmployeeRanks AS (
Select *,
Dense_rank() Over (Partition by department order by salary desc) as salary_rank       
From Employees
)
Select emp_id, emp_name, department, salary, salary_rank
From EmployeeRanks
Where salary_rank <= 3
Order by department, salary_rank, emp_name;


-- 5. Find employees who share the same salary.
With SalaryCounts AS (
Select salary, count(*) as employee_count
From employees
Group by salary
)
Select e.emp_id, e.emp_name, e.department, e.salary
From Employees e
Join SalaryCounts s ON s.salary = e.salary
Where s.employee_count > 1
Order by e.salary desc, e.emp_name;


-- 6. Find the highest-paid employee(s) in each department, including ties.
With RankedEmployees AS (
Select *,
Rank() Over (Partition by department order by salary desc) as salary_rank
From Employees
)
Select emp_id, emp_name, department, salary
From RankedEmployees
Where salary_rank = 1;
