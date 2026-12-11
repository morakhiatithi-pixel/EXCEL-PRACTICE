CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees VALUES
(1,'Frank','Sales',45000),
(2,'Charlie','IT',75000),
(3,'Grace','Sales',55000),
(4,'David','IT',75000),
(5,'Eve','IT',90000),
(6,'Bob','HR',60000),
(7,'Alice','HR',50000),
(8,'Heidi','Sales',55000);

SELECT * FROM employees;

-- 1. ROW_NUMBER()

-- Assigns a unique row number ordered by highest salary first
select
emp_id, name, department, salary,
row_number() over (order by salary desc) as salary_rank_seq
from employees;


-- Assigns a unique sequence number within each department ordered by lowest salary first
select
emp_id, name, department, salary,
row_number() over (partition by department order by salary) as dept_salary_seq
from employees;


-- 2. RANK()

-- Ranks all employees by salary globally (ties share the same rank, next rank skips)
select
emp_id, name, department, salary,
rank() over (order by salary desc) as global_salary_rank
from employees;


-- Ranks employees by salary within their respective departments (ties share rank, next rank skips)
select
emp_id, name, department, salary,
rank() over (partition by department order by salary desc) as dept_salary_rank
from employees;


-- 3. DENSE_RANK()

-- Ranks all employees by salary globally without skipping numbers after ties
select
emp_id, name, department, salary,
dense_rank() over (order by salary desc) as global_salary_dense_rank
from employees;


-- Ranks employees by salary within their respective departments without skipping numbers after ties
select
emp_id, name, department, salary,
dense_rank() over (partition by department order by salary desc) as dept_salary_dense_rank
from employees;


-- 4. LAG()

-- -- Retrieves the salary of the next higher-paid employee globally (ordered by salary descending) (ordered by salary descending)
select
emp_id, name, department, salary,
lag(salary, 1) over (order by salary desc) as previous_row_salary
from employees;


-- Retrieves the salary from 2 rows back, returning 0 instead of NULL for the first two rows (ordered by salary descending)
select
emp_id, name, department, salary,
lag(salary, 2, 0) over (order by salary desc) as salary_2_rows_prev
from employees;


-- Retrieves the salary from the previous row within the same department
select 
emp_id, name, department, salary,
lag(salary, 1,0) over (partition by department order by salary desc)
from employees order by department desc;


-- 5. LEAD() 

-- Retrieves the salary from the next row, returning 0 instead of NULL for the last row
select 
emp_id, name, department, salary,
lead(salary, 1,0) over (order by salary) as next_row_salary
from employees;


-- Retrieves the salary from 2 rows ahead, returning 0 instead of NULL for the last two rows
select 
emp_id, name, department, salary,
lead(salary, 2,0) over (order by salary) as salary_2_rows_ahead
from employees;


-- Retrieves the salary of the next lower-paid employee globally (ordered by salary descending)
select 
emp_id, name, department, salary,
lead(salary, 1,0) over (order by salary desc) as next_lower_salary
from employees;


-- Retrieves the salary of the next lower-paid employee within the same department
select 
emp_id, name, department, salary,
lead(salary, 1,0) over (partition by department order by salary desc) as dept_next_lower_salary
from employees;


-- 6. Aggregate Window Functions (SUM(), AVG(), MIN(), MAX(), etc)

-- Displays total company payroll alongside every individual employee record
select 
emp_id, name, department, salary,
sum(salary) over() as total_company_payroll
from employees;


-- Calculates a cumulative running total of salary across the company ordered alphabetically by employee name
select 
emp_id, name, department, salary,
sum(salary) over(order by name) as cumulative_payroll_by_name
from employees;


-- Displays the total department payroll alongside each employee record in that department
select 
emp_id, name, department, salary,
sum(salary) over(partition by department) as total_dept_payroll
from employees;


-- Calculates a cumulative running total of salary within each department ordered from highest to lowest salary
select  
name, department, salary,
sum(salary) over (partition by department order by salary desc) as dept_running_total_by_salary
from employees;


-- Explicitly defines the default RANGE frame behavior from previous query (groups identical salaries together into the same running total).
select
name, department, salary,
sum(salary) over (partition by department order by salary desc range between unbounded preceding and current row) as dept_running_total_by_salary
from employees;


-- Calculates a department-level running total line-by-line using physical ROWS (gives distinct running totals even for tied salaries).
select
name, department, salary,
sum(salary) over (partition by department order by salary desc rows between unbounded preceding and current row) as dept_running_total_by_salary
from employees;


-- Calculates a company-wide running total across all employees ordered by highest salary first using physical row frame processing.
select
name, department, salary,
sum(salary) over (order by salary desc rows between unbounded preceding and current row) as running_total_by_salary
from employees;


alter table employees 
add hire_date date;



update employees
set hire_date = case emp_id
    when 1 then '2026-08-01'
    when 2 then '2026-08-02'
    when 3 then '2026-08-03'
    when 4 then '2026-08-04'
    when 5 then '2026-08-05'
    when 6 then '2026-08-06'
    when 7 then '2026-08-07'
    when 8 then '2026-08-08'
end
where emp_id in (1, 2, 3, 4, 5, 6, 7, 8);


-- Calculates a moving salary total across a 4-row window (current row + up to 3 preceding rows) sorted chronologically by hire date.
select 
name, salary, hire_date,
sum(salary) over (
order by hire_date asc
rows between 3 preceding and current row) as rolling_7_day_salary_total
from employees;
