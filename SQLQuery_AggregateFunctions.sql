CREATE DATABASE store_analytics;

USE store_analytics;

CREATE TABLE sales_transactions (
    transaction_id INT PRIMARY KEY,
    store_region VARCHAR(20) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity INT,
    sale_amount DECIMAL(10, 2),
    discount_applied BIT NOT NULL,
    created_at DATETIME NOT NULL
);

INSERT INTO sales_transactions 
    (transaction_id, store_region, category, quantity, sale_amount, discount_applied, created_at)
VALUES
    (1001, 'North', 'Electronics', 2,    1200.00, 1, '2024-01-15 08:30:00'),
    (1002, 'South', 'Furniture',   1,    450.00,  0, '2024-01-15 09:15:00'),
    (1003, 'North', 'Electronics', 5,    150.00,  1, '2024-01-15 10:00:00'),
    (1004, 'East',  'Apparel',     3,    90.00,   0, '2024-01-16 11:20:00'),
    (1005, 'West',  'Furniture',   2,    800.00,  1, '2024-01-16 14:45:00'),
    (1006, 'South', 'Apparel',     1,    45.00,   0, '2024-01-17 09:00:00'),
    (1007, 'North', 'Furniture',   NULL, 0.00,    0, '2024-01-17 12:30:00'),
    (1008, 'East',  'Electronics', 1,    650.00,  1, '2024-01-18 15:10:00'),
    (1009, 'West',  'Apparel',     4,    NULL,    0, '2024-01-18 16:40:00'),
    (1010, 'South', 'Electronics', 2,    1100.00, 1, '2024-01-19 18:05:00');

-- View all raw records in the table to understand the baseline dataset
SELECT *
FROM sales_transactions;


-- Overall aggregate summaries across the entire table
SELECT
     COUNT(*)AS total_rows,
     COUNT(sale_amount) AS non_null_sales_count,
     COUNT(DISTINCT category) AS unique_categories,
     SUM(sale_amount) AS total_revenue,
     AVG(sale_amount) AS average_sale,
     MIN(sale_amount) AS lowest_sale,
     MAX(sale_amount) AS highest_sale
FROM sales_transactions;