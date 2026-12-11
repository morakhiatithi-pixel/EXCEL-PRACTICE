CREATE DATABASE enterprise;

USE enterprise;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    created_at DATETIME NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    fulfilled_at DATETIME
);

INSERT INTO customers (customer_id, customer_name, city, created_at)
    VALUES
    (1, 'Alice', 'New York', '2024-01-10 09:15:00'),
    (2, 'Bob', 'Chicago', '2024-01-12 14:30:00'),
    (3, 'Charlie', 'Los Angeles', '2024-01-15 11:00:00'),
    (4, 'Diana', 'Houston', '2024-01-20 16:45:00'),
    (5, 'Evan', NULL, '2024-01-22 08:00:00');

INSERT INTO orders (order_id, customer_id, order_date, total_amount)
    VALUES
    (101, 1, '2024-02-01', 150.00),
    (102, 2, '2024-02-02', 200.00),
    (103, 3, '2024-02-03', 350.00),
    (104, 3, '2024-02-04', 50.00),
    (105, 5, '2024-02-05', 120.00),
    (106, NULL, '2024-02-06', 75.00);

INSERT INTO order_items (item_id, order_id, product_name, quantity, unit_price, fulfilled_at)
VALUES
    (1, 101, 'Laptop Stand', 1, 50.00, '2024-02-01 13:00:00'),
    (2, 101, 'USB Cable', 2, 50.00, '2024-02-01 13:05:00'),
    (3, 102, 'Wireless Mouse', 1, 200.00, '2024-02-02 16:20:00'),
    (4, 103, 'Mechanical Keyboard', 1, 350.00, '2024-02-04 10:00:00'),
    (5, 104, 'Monitor Mount', 1, 40.00, '2024-02-05 11:30:00'),
    (6, NULL, 'Unassigned Stock', 5, 10.00, NULL);
   


SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;


-- Fetches only the customers who have placed an order, combining their details with their matching order records.
SELECT
C.CUSTOMER_ID,
C.CUSTOMER_NAME,
C.CITY,
O.ORDER_ID,
O.ORDER_DATE,
O.TOTAL_AMOUNT
FROM CUSTOMERS C
INNER JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID;


-- 'JOIN' can be used instead of 'INNER JOIN', as the default join type in SQL is INNER JOIN (the INNER keyword is optional).
SELECT
C.CUSTOMER_ID,
C.CUSTOMER_NAME,
C.CITY,
O.ORDER_ID,
O.ORDER_DATE,
O.TOTAL_AMOUNT
FROM CUSTOMERS C
JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID;


-- LEFT OUTER JOIN (or LEFT JOIN)
-- Fetches ALL customers regardless of whether they placed an order; non-matching orders display as NULL.
SELECT
C.CUSTOMER_ID,
C.CUSTOMER_NAME,
C.CITY,
O.ORDER_ID,
O.ORDER_DATE,
O.TOTAL_AMOUNT
FROM CUSTOMERS C
LEFT JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID;


-- RIGHT OUTER JOIN (or RIGHT JOIN)
SELECT
C.CUSTOMER_ID,
C.CUSTOMER_NAME,
C.CITY,
O.ORDER_ID,
O.ORDER_DATE,
O.TOTAL_AMOUNT
FROM CUSTOMERS C
RIGHT JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID;


-- FULL OUTER JOIN (or FULL JOIN)
SELECT
C.CUSTOMER_ID,
C.CUSTOMER_NAME,
C.CITY,
O.ORDER_ID,
O.ORDER_DATE,
O.TOTAL_AMOUNT
FROM CUSTOMERS C
FULL JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID;


-- LEFT ANTI JOIN
SELECT
    C.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    C.CITY
FROM CUSTOMERS C
LEFT JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE O.ORDER_ID IS NULL;


-- RIGHT ANTI JOIN
SELECT
    O.ORDER_ID,
    O.ORDER_DATE,
    O.TOTAL_AMOUNT
FROM CUSTOMERS C
RIGHT JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE C.CUSTOMER_ID IS NULL;


-- FULL OUTER ANTI JOIN (or OUTER ANTI JOIN)
SELECT
    C.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    C.CITY,
    O.ORDER_ID,
    O.ORDER_DATE,
    O.TOTAL_AMOUNT
FROM CUSTOMERS C
FULL JOIN ORDERS O ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE C.CUSTOMER_ID IS NULL OR O.ORDER_ID IS NULL;

-- THIS QUERY IS FOR WHEN EVRY TABLE IS JOINED
select * from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id;

-- CROSS JOIN (Cartesian Product)

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);

CREATE TABLE compulsory_subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(50)
);

INSERT INTO students VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO compulsory_subjects VALUES 
(101, 'Mathematics'),
(102, 'Data Science');

SELECT * FROM students;
SELECT * FROM compulsory_subjects;


-- Result size: 3 students * 2 subjects = 6 total rows.
SELECT
    S.STUDENT_ID,
    S.STUDENT_NAME,
    SUB.SUBJECT_ID,
    SUB.SUBJECT_NAME
FROM STUDENTS S
CROSS JOIN COMPULSORY_SUBJECTS SUB;


-- SELF JOIN

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    job_title VARCHAR(50),
    manager_id INT
);


INSERT INTO employees VALUES 
(1, 'Sarah', 'CEO', NULL),
(2, 'David', 'Engineering Lead', 1),
(3, 'Emma', 'Software Engineer', 2),
(4, 'Frank', 'QA Engineer', 2),
(5, 'Grace', 'HR Specialist', 1);


-- LEFT JOIN
SELECT
    E.EMPLOYEE_ID,
    E.EMPLOYEE_NAME,
    E.JOB_TITLE,
    ISNULL(M.EMPLOYEE_NAME, 'NO MANAGER') AS MANAGER_NAME
FROM EMPLOYEES E
LEFT JOIN EMPLOYEES M ON E.MANAGER_ID = M.EMPLOYEE_ID;


-- Joining Multiple Tables
SELECT
    C.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    C.CITY,
    O.ORDER_ID,
    O.ORDER_DATE,
    OI.PRODUCT_NAME,
    OI.QUANTITY,
    OI.UNIT_PRICE,
    (OI.QUANTITY * OI.UNIT_PRICE) AS LINE_TOTAL
FROM CUSTOMERS C
INNER JOIN ORDERS O
    ON C.CUSTOMER_ID = O.CUSTOMER_ID
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID;



CREATE TABLE users (
    user_id INT,
    user_name VARCHAR(50)
);

CREATE TABLE user_subscriptions (
    user_id INT,
    plan_name VARCHAR(50)
);

INSERT INTO users (user_id, user_name) VALUES 
(1, 'Alice'),
(2, 'Bob'),
(2, 'Bob'),
(3, 'Charlie'),
(NULL, 'Guest User');

INSERT INTO user_subscriptions (user_id, plan_name) VALUES 
(1, 'Basic'),
(2, 'Pro'),
(2, 'Enterprise'),
(4, 'Premium'),
(NULL, 'Trial');


-- Inner join
SELECT
    U.USER_ID ASTABLE_A_ID,
    U.USER_NAME,
    S.USER_ID AS TABLE_B_ID,
    S.PLAN_NAME
FROM USERS U
INNER JOIN USER_SUBSCRIPTIONS S
    ON U.USER_ID = S.USER_ID;


-- Left join
SELECT
    U.USER_ID ASTABLE_A_ID,
    U.USER_NAME,
    S.USER_ID AS TABLE_B_ID,
    S.PLAN_NAME
FROM USERS U
LEFT JOIN USER_SUBSCRIPTIONS S
    ON U.USER_ID = S.USER_ID


-- Right join
SELECT
    U.USER_ID ASTABLE_A_ID,
    U.USER_NAME,
    S.USER_ID AS TABLE_B_ID,
    S.PLAN_NAME
FROM USERS U
RIGHT JOIN USER_SUBSCRIPTIONS S
    ON U.USER_ID = S.USER_ID


-- Full outer join
SELECT
    U.USER_ID ASTABLE_A_ID,
    U.USER_NAME,
    S.USER_ID AS TABLE_B_ID,
    S.PLAN_NAME
FROM USERS U
FULL JOIN USER_SUBSCRIPTIONS S
    ON U.USER_ID = S.USER_ID
