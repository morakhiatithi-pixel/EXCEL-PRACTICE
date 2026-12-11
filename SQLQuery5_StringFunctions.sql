CREATE DATABASE emp;

USE emp;

CREATE TABLE employees (
    EmpId VARCHAR(10) PRIMARY KEY,
    [Name] VARCHAR(100) NOT NULL,
    JobTitle VARCHAR(50) NOT NULL,
    DepartmentCode VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL,
    BaseSalary DECIMAL(10,2) NOT NULL
);


INSERT INTO employees (EmpId, [Name], JobTitle, DepartmentCode, HireDate, BaseSalary) VALUES
('EMP-1001', '  Sarah ', 'Database administrator', 'IT-101: Infrastructure', '2018-03-15', 125000.50),
('EMP-1002', ' Marcus   Vance ', 'Software engineer', 'ENG-202: Software Development', '2016-07-22', 142000.00),
('EMP-1003', '   Elena   Rostova   ', 'Data analyst', 'FIN-301: Business Intelligence', '2021-11-05', 88500.75),
('EMP-1004', '   David   Chen ', 'DevOps engineer', 'ENG-203: Cloud Operations', '2022-01-10', 115000.00),
('EMP-1005', 'Amara    Okafor   ', 'HR director', 'HR-401: Human Resources', '2015-05-30', 165000.25),
('EMP-1006', '  Liam   Connor  ', 'Frontend developer', 'ENG-202: Software Development', '2023-04-18', 92000.00),
('EMP-1007', '    Priya   Patel ', 'Financial specialist', 'FIN-302: Corporate Accounting', '2020-09-12', 98000.00),
('EMP-1008', ' Lucas    Silva    ', 'Cybersecurity lead', 'SEC-501: Security Operations', '2017-02-14', 150000.00),
('EMP-1009', '  Sofia   Thorne  ', 'Automation engineer', 'ENG-204: Quality Assurance', '2019-08-01', 103000.50),
('EMP-1010', ' Hiroshi   Tanaka   ', 'Enterprise architect', 'IT-102: Systems Architecture', '2014-06-25', 185000.00);


SELECT * FROM employees;

SELECT
LEFT(EmpID, 3) AS Emp,
RIGHT(EmpID, 4) As ID
FROM employees;

SELECT
SUBSTRING(EmpID, 1, 3) AS emp,
SUBSTRING(EmpID, 4, 1) AS dash,
SUBSTRING(EmpID, 5, 4) AS id
FROM employees;

SELECT
LEN([Name]) AS [Length],
TRIM([Name]) AS Name1, LEN(TRIM([Name])) AS lenght1,
LTRIM([Name]) AS [Name2], LEN(LTRIM([Name])) AS lenght2,
RTRIM([Name]) AS [Name2], LEN(RTRIM([Name])) AS length3 
FROM employees;

SELECT 
DATALENGTH([Name]) as [length],   -- DATALENGTH: Returns the exact memory size in bytes, counting all characters including both leading and trailing spaces.
TRIM([Name]) as Name1, DATALENGTH(TRIM([Name])) AS length1, 
LTRIM([Name]) AS [Name2], DATALENGTH(LTRIM([Name])) AS length2,
RTRIM([Name]) AS [Name2], DATALENGTH(RTRIM([Name])) AS length3 
FROM employees;


SELECT 
    TRIM([Name]) AS FullName,
    CASE 
        WHEN CHARINDEX(' ', TRIM([Name])) > 0                                   -- Checks if a space exists in the trimmed name (returns TRUE if > 0, meaning multi-word name)
        THEN SUBSTRING(TRIM([Name]), 1, CHARINDEX(' ', TRIM([Name])) - 1)
        ELSE TRIM([Name])
    END AS FirstName,
    CASE 
        WHEN CHARINDEX(' ', TRIM([Name])) > 0 
        THEN TRIM(SUBSTRING(TRIM([Name]), CHARINDEX(' ', TRIM([Name])) + 1, LEN(TRIM([Name]))))
        ELSE ''                                                                 -- Returns an empty string ('') if no space exists; note that this is NOT a NULL value
    END AS LastName
FROM employees; 


SELECT 
    JobTitle,
    UPPER(JobTitle) AS upper_title,
    LOWER(JobTitle) AS lower_title,
    CASE 
        WHEN CHARINDEX(' ', JobTitle) > 0 
        THEN 
            CONCAT(
                UPPER(SUBSTRING(JobTitle, 1,1)),
                LOWER(SUBSTRING(JobTitle, 2, CHARINDEX(' ', JobTitle) - 2)), -- Subtract 2 from space position (-1 for skipped 1st letter, -1 to exclude the space)
                ' ',
                UPPER(SUBSTRING(JobTitle, CHARINDEX(' ', JobTitle) + 1, 1)),
                LOWER(SUBSTRING(JobTitle, CHARINDEX(' ', JobTitle) + 2, LEN(JobTitle)))  -- Start at SpacePos + 2 (+1 to skip space, +1 to skip the capitalized 1st letter of Word 2)
            )
        ELSE 
            CONCAT(
                UPPER(SUBSTRING(JobTitle, 1,1)),
                LOWER(SUBSTRING(JobTitle, 2, LEN(JobTitle)))
            )
    END AS proper_title
FROM employees;


SELECT 
REPLACE(DepartmentCode, ':', ' -> ') AS Dept 
from employees;


SELECT
STUFF(EmpID, 1, 3, 'Staff') AS StaffID
FROM employees;


SELECT
CONCAT(EmpId,':', NULL, ',', HireDate, '~', BaseSalary) AS Data1,
DATALENGTH(CONCAT(EmpId,':', NULL, ',', HireDate, '~', BaseSalary)) AS L1,
CONCAT_WS(':', EmpId, NULL, HireDate, BaseSalary) AS Data2,
DATALENGTH(CONCAT_WS(':', EmpId, NULL, HireDate, BaseSalary)) AS L2
FROM employees;


SELECT 
STRING_AGG(EmpId, ', ') AS ommaseparated_id 
from employees;


