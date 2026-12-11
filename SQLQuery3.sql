-- ---------------------------------------------------------------------------------------------------------------------

CREATE DATABASE ecomm;



USE ecomm;

-- ---------------------------------------------------------------------------------------------------------------------

-- Customer Dimension Table
CREATE TABLE customer (
    custid INT PRIMARY KEY,
    cust_segment VARCHAR(50) NOT NULL
);



-- Product Dimension Table
CREATE TABLE Product (
    prod_id INT PRIMARY KEY,
    prod_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    subcategory VARCHAR(50) NOT NULL
);



-- Orders Fact Table
CREATE TABLE orders (
    order_id INT NOT NULL,
    cust_id INT NOT NULL,
    prod_id INT NOT NULL,
    sales DECIMAL(10, 2) NOT NULL,
    profit DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_Orders_Customer FOREIGN KEY (cust_id) REFERENCES customer(custid),
    CONSTRAINT FK_Orders_Product FOREIGN KEY (prod_id) REFERENCES Product(prod_id)
);

-- ---------------------------------------------------------------------------------------------------------------------

-- Insert into customer (10 Customers)
INSERT INTO customer (custid, cust_segment) VALUES
(1, 'Consumer'),
(2, 'Corporate'),
(3, 'Home Office'),
(4, 'Consumer'),
(5, 'Small Business'),
(6, 'Corporate'),
(7, 'Consumer'),
(8, 'Home Office'),
(9, 'Small Business'),
(10, 'Consumer');



-- Insert into Product
INSERT INTO Product (prod_id, prod_name, category, subcategory) VALUES
(101, 'Ergonomic Chair', 'Furniture', 'Chairs'),
(102, 'Wireless ^Mouse', 'Technology', 'Accessories'),
(103, 'A_4% Paper Ream', 'Office Supplies', 'Paper'),
(104, 'LED Monitor [27]-inch', 'Technology', 'Monitors'),
(105, 'Standing Desk', 'Furniture', 'Desks');


-- Insert into orders
INSERT INTO orders (order_id, cust_id, prod_id, sales, profit) VALUES
(5001, 1, 101, 250.00, 45.00),
(5001, 1, 102, 30.00, 8.50),
(5002, 2, 103, 15.00, 3.20),
(5003, 3, 104, 300.00, 60.00),
(5003, 3, 105, 450.00, 85.00),
(5004, 4, 102, 30.00, 8.50),
(5005, 5, 101, 250.00, 40.00),
(5006, 6, 105, 450.00, 90.00),
(5007, 7, 103, 30.00, 6.40),
(5008, 8, 104, 300.00, 55.00),
(5009, 9, 101, 250.00, 42.00),
(5009, 9, 102, 30.00, 8.50),
(5010, 10, 103, 15.00, 3.00);

-- ---------------------------------------------------------------------------------------------------------------------

SELECT * FROM customer;
SELECT * FROM [product];
SELECT * FROM orders;


-- Assign business tier categories based on customer segment
SELECT *,
    CASE
        WHEN cust_segment = 'Consumer' THEN 'Tier 1'
        WHEN cust_segment = 'Corporate' THEN 'Tier 2'
        WHEN cust_segment = 'Home Office' THEN 'Tier 3'
        ELSE 'Tier 4'
    END AS Tier
FROM customer;



-- Calculate cost dynamically by subtracting profit from sales revenue
SELECT order_id, sales AS revenue, profit, (sales - profit) AS cost 
FROM orders;



-- Filter orders table to display only transactions with a profit greater than $20.00
SELECT * 
FROM orders 
WHERE profit > 20.00;


-- Filter orders with profit between $5.00 and $20.00 (inclusive)
SELECT *
FROM orders
WHERE profit >=5.00 AND profit <=20.00;


-- Retrieve all orders where profit is between $5.00 and $20.00 (inclusive)
SELECT *
FROM orders
WHERE profit BETWEEN 5.00 AND 20.00;


-- Retrieve high-value orders with sales of at least $300.00 and profit of at least $50.00
SELECT * 
FROM orders 
WHERE sales >= 300.00 AND profit >= 50.00;


-- Retrieve even-numbered product IDs within the 'Accessories' subcategory
SELECT * 
FROM [product]
WHERE prod_id%2 = 0 AND Subcategory = 'Accessories';


-- Retrieve odd-numbered product IDs
SELECT * 
FROM [product]
WHERE prod_id%2 <> 0;


-- Retrieve odd-numbered product IDs
SELECT * 
FROM [product]
WHERE prod_id%2 != 0;


-- Retrieve products that belong to the 'Furniture' category OR the 'Paper' subcategory
SELECT * 
FROM [product] 
WHERE category = 'Furniture' OR subcategory = 'Paper';



-- Retrieve customers belonging to either the 'Corporate' or 'Home Office' segment
SELECT * 
FROM customer 
WHERE cust_segment = 'Corporate' OR cust_segment = 'Home Office';



-- Retrieve customers belonging to either the 'Corporate' or 'Home Office' segment
SELECT * 
FROM customer 
WHERE cust_segment IN ('Corporate', 'Home Office');

-- By default in SQL Server, LIKE is CASE-INSENSITIVE
-- Retrieve all products where the product name contains the letter 'E'
SELECT * 
FROM [product]
WHERE prod_name LIKE '%E%';

-- The caret ^ only acts as a special character inside square brackets [^], where it performs negation (e.g., [^A-E]).
-- Outside of square brackets, T-SQL treats ^ as a standard literal character, so it does not require an escape character.
SELECT * 
FROM [product] 
WHERE prod_name LIKE '%^%';



-- Retrieve all products where the product name contains a literal opening bracket '['
-- NOTE: The '!' is designated as the ESCAPE character to neutralize the special wildcard meaning of '['.
-- TIP: You can use any alternative symbol as the escape character (e.g., ESCAPE '#' or ESCAPE '/'), 
-- or simply wrap the bracket in itself: LIKE '%[[]%'
SELECT * 
FROM [product] 
WHERE prod_name LIKE '%![%' ESCAPE '!';

SELECT * 
FROM [product] 
WHERE prod_name LIKE '%[[]%' ESCAPE '!';



SELECT * 
FROM [product] 
WHERE prod_name LIKE '%/_%' ESCAPE '/';



SELECT * 
FROM [product] 
WHERE prod_name LIKE '%/%%' ESCAPE '/';



-- Case sensitive
SELECT * 
FROM [product]
WHERE prod_name COLLATE Latin1_General_CS_AS LIKE '%E%';



-- Retrieve products where the product name starts with the letter 'E'
SELECT * 
FROM [product]
WHERE prod_name LIKE 'E%';



-- Retrieve products containing 'E', followed by any single character, followed by 'e'
SELECT * 
FROM [product]
WHERE prod_name LIKE '%E_e%';



-- Retrieve products whose names start with any letter between 'A' and 'E' (inclusive)
SELECT * 
FROM [product]
WHERE prod_name LIKE '[A-E]%';



-- Retrieve products whose names DO NOT start with any letter between 'A' and 'E'
SELECT * 
FROM [product]
WHERE prod_name LIKE '[^A-E]%';



-- Retrieve products whose names DO NOT start with any numeric digit (0-9)
SELECT * 
FROM [product]
WHERE prod_name LIKE '[^0-9]%';



-- Retrieve products whose names start with any vowel ('A', 'E', 'I', 'O', or 'U')
SELECT * 
FROM [product]
WHERE prod_name LIKE '[AEIOU]%';



-- Retrieve products whose names contain at least one letter AND at least one number
SELECT * 
FROM [product]
WHERE prod_name LIKE '%[a-zA-Z]%' 
  AND prod_name LIKE '%[0-9]%';



-- Get unique customer segments
SELECT DISTINCT cust_segment 
FROM customer;



-- Retrieve all orders with sales of $250 or more, sorted in ascending order by sales amount
-- ORDER BY defaults to ASC (lowest sales first, highest sales last)
SELECT * 
FROM orders
WHERE sales >=250
ORDER BY sales;



-- Retrieve the top 3 orders with sales of $250 or more, sorted by lowest sales first
SELECT TOP 3 * 
FROM orders
WHERE sales >=250
ORDER BY sales;



-- Retrieve all orders with sales of $250 or more, sorted in descending order by sales amount
SELECT * 
FROM orders
WHERE sales >=250
ORDER BY sales DESC;



-- Retrieve the top 3 highest sales orders that are $250 or greater
-- Combines TOP with DESC to get the top 3 largest sale values
SELECT TOP 3 * 
FROM orders
WHERE sales >=250
ORDER BY sales DESC;



-- Retrieve all orders with sales of $250 or more, sorted in descending order by sales amount
-- NOTE: DESC places the highest sales values at the top and lowest at the bottom
SELECT * 
FROM orders
WHERE sales >=250
ORDER BY sales DESC;



-- Retrieve all orders with sales of $250 or more, sorted from highest to lowest, skipping the top 2 highest sales
SELECT * 
FROM orders
WHERE sales >=250
ORDER BY sales DESC OFFSET 2 ROWS;



-- 'TOP' and 'OFFSET' cannot be used together in the same query scope
-- Retrieve 3 orders starting from the 3rd highest sale (skipping the top 2 highest sales of $250 or more)
SELECT * 
FROM orders
WHERE sales >=250
ORDER BY sales DESC 
OFFSET 2 ROWS
FETCH NEXT 3 ROWS ONLY;



-- Aggregate sales by order_id to calculate the total sales amount per order
SELECT order_id, SUM(sales) AS total_sales
FROM orders
GROUP BY order_id;



-- Aggregate sales per order_id, filter for total sales of $300 or less, and sort from highest to lowest total
-- HAVING filters aggregated results AFTER GROUP BY, whereas WHERE filters raw rows BEFORE aggregation
SELECT order_id, SUM(sales) AS total_sales
FROM orders
GROUP BY order_id
HAVING SUM(sales) <= 300
ORDER BY total_sales DESC;



-- Retrieve the top 3 highest-value odd-numbered orders whose total sales are $300 or less
SELECT TOP 3 order_id, SUM(sales) AS total_sales
FROM orders
WHERE order_id % 2 <> 0
GROUP BY order_id
HAVING SUM(sales) <= 300
ORDER BY total_sales DESC;



-- Retrieve 3 odd-numbered orders (whose total sales are $300 or less), 
-- sorted from highest to lowest total sales, skipping the single highest order total
SELECT order_id, SUM(sales) AS total_sales
FROM orders
WHERE order_id % 2 <> 0
GROUP BY order_id
HAVING SUM(sales) <= 300
ORDER BY total_sales DESC
OFFSET 1 ROWS
FETCH NEXT 3 ROWS ONLY;

-- --------------------------------------









