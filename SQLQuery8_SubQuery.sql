-- =====================================================================================================================
-- SQL SUBQUERIES
-- =====================================================================================================================

USE ecomm;

-- BASE TABLES REFERENCE

SELECT * FROM customer;
SELECT * FROM orders;
SELECT * FROM [product];

-- =====================================================================================================================
-- 1. HARDCODED LIST FILTERING (IN vs NOT IN)
-- Used for static values like status codes, state abbreviations, or fixed IDs.
-- =====================================================================================================================

-- [IN] Expands to chained OR conditions.
SELECT *
FROM orders
WHERE prod_id IN (101, 102, 105);

-- [IN WITH NULL] Returns matching rows because a single TRUE in OR evaluation resolves the condition to TRUE.
SELECT *
FROM orders
WHERE prod_id IN (101, 102, 105, NULL);

-- [NOT IN] Expands to chained AND conditions.
SELECT *
FROM customer
WHERE cust_segment NOT IN ('Consumer', 'Corporate');

-- [NOT IN WITH NULL] CRITICAL ISSUE: A single NULL forces non-matching rows to UNKNOWN, returning 0 rows total.
SELECT *
FROM customer
WHERE cust_segment NOT IN ('Consumer', 'Corporate', NULL);

-- =====================================================================================================================
-- 2. SCALAR SUBQUERIES
-- Subqueries that evaluate to a single value (1 row, 1 column).
-- =====================================================================================================================

-- Ex 1: Filter rows where sales exceed the overall average sales.
SELECT order_id, sales
FROM orders
WHERE sales > (
SELECT AVG(sales)
FROM orders
);

with overall_avg as (
select avg (sales) as avg_sales from orders
)
select o.order_id,o.sales from orders o cross join overall_avg as os
where o.sales > os.avg_sales;

-- Ex 2: Scalar subquery combined with JOINs to retrieve category-specific threshold values.
SELECT prod_id, sales, profit
FROM orders o
WHERE profit > (
SELECT AVG(o.profit)
FROM orders o
JOIN [product] p ON o.prod_id = p.prod_id
WHERE p.category = 'Technology'
);

with technology_avg as (
select avg(o.profit) as average_profit from orders o join [product] o on o.prod_id = p.prod_id
where p.category = 'technology'
)
select prod_id, sales, profit from orders o cross join technology_avg as TA
where o.profit > ta.technology

-- Ex 3: Using a scalar subquery inside a HAVING clause to filter groups against global metrics.
SELECT cust_id, SUM(sales) AS total_sales
FROM orders
GROUP BY cust_id
HAVING SUM(sales) > (SELECT AVG(sales) FROM orders);

-- =====================================================================================================================
-- 3. MULTI-ROW SUBQUERIES (IN, ANY/SOME, EXISTS)
-- Subqueries that return a single column containing multiple rows.
-- =====================================================================================================================

-- Method 1 (IN): Simple and clear syntax for static or subquery list matching.
SELECT *
FROM orders
WHERE cust_id IN (
SELECT custid
FROM customer
WHERE cust_segment = 'Consumer'
);

-- Method 2 (= ANY): Functionally equivalent to IN; checks equality against any value in the list.
SELECT *
FROM orders
WHERE cust_id = ANY (
SELECT custid
FROM customer
WHERE cust_segment = 'Consumer'
);

-- Method 3 (EXISTS): Correlated existence check.
-- PREFERRED PRACTICE: EXISTS is preferred over IN when subquery results are dynamic or large due to better execution plans and safe NULL handling.
SELECT o.*
FROM orders o
WHERE EXISTS (
SELECT 1
FROM customer c
WHERE c.cust_segment = 'Consumer'
AND c.custid = o.cust_id
);

-- =====================================================================================================================
-- 4. HANDLING UNMATCHED RECORDS (NOT IN vs NOT EXISTS / ALL)
-- =====================================================================================================================

-- DANGER: Returns 0 rows if the subquery produces even a single NULL value.
SELECT custid, cust_segment
FROM customer
WHERE custid NOT IN (
SELECT DISTINCT cust_id
FROM orders
);

-- DANGER: Equivalent to NOT IN; also fails when NULLs exist in the subquery.
SELECT custid, cust_segment
FROM customer
WHERE custid <> ALL (
SELECT DISTINCT cust_id
FROM orders
);

-- WORKAROUND: Explicitly filtering out NULLs makes NOT IN safe to use.
SELECT custid, cust_segment
FROM customer
WHERE custid NOT IN (
SELECT DISTINCT cust_id
FROM orders
WHERE cust_id IS NOT NULL
);

-- PREFERRED PRACTICE: NOT EXISTS naturally handles NULLs without unexpected zero-row results and performs better on large data.
SELECT c.custid, c.cust_segment
FROM customer c
WHERE NOT EXISTS (
SELECT 1
FROM orders o
WHERE o.cust_id = c.custid
);

-- =====================================================================================================================
-- 5. QUANTIFIED COMPARISONS (> ALL, > ANY) AND AGGREGATE EQUIVALENTS
-- =====================================================================================================================

-- 5A. GREATER THAN ALL (> ALL)

-- Using > ALL: Evaluates to UNKNOWN if any NULL is returned by the subquery.
SELECT order_id, prod_id, sales
FROM orders
WHERE sales > ALL (
SELECT sales
FROM orders
WHERE prod_id = 103 AND sales IS NOT NULL
);

-- PREFERRED PRACTICE: MAX() is clearer, immune to NULL issues, and optimizes far better than > ALL.
SELECT order_id, prod_id, sales
FROM orders
WHERE sales > (
SELECT MAX(sales)
FROM orders
WHERE prod_id = 103
);

-- 5B. GREATER THAN ANY (> ANY)

-- SOME and ANY are 100% interchangeable
-- Using > ANY: Evaluates to UNKNOWN if the subquery returns only NULLs.
SELECT order_id, prod_id, sales
FROM orders
WHERE sales > ANY (
SELECT sales
FROM orders
WHERE prod_id = 103 AND sales IS NOT NULL
);

-- PREFERRED PRACTICE: MIN() is cleaner and immune to subquery NULL traps.
SELECT order_id, prod_id, sales
FROM orders
WHERE sales > (
SELECT MIN(sales)
FROM orders
WHERE prod_id = 103
);

-- =====================================================================================================================
-- 6. CORRELATED SUBQUERIES
-- Re-evaluates once for every row processed by the outer query.
-- =====================================================================================================================

-- Ex 1: Products that have been ordered at least once.
SELECT p.prod_id, p.prod_name
FROM [product] p
WHERE EXISTS (
SELECT 1
FROM orders o
WHERE o.prod_id = p.prod_id
);

-- Ex 2: Products that have never been ordered.
SELECT p.prod_id, p.prod_name
FROM [product] p
WHERE NOT EXISTS (
SELECT 1
FROM orders o
WHERE o.prod_id = p.prod_id
);

-- Ex 3: SELECT clause correlated subquery to aggregate attributes per row.
SELECT
o.order_id,
o.cust_id,
o.sales,
(SELECT COUNT(*)
FROM orders o2
WHERE o2.cust_id = o.cust_id) AS total_orders_by_cust
FROM orders o;

-- =====================================================================================================================
-- 7. DERIVED TABLES & NESTED SUBQUERIES
-- Temporary result sets generated in the FROM clause; must always have an alias.
-- =====================================================================================================================

-- Ex 1: Derived table to compute an average of pre-aggregated customer values.
SELECT AVG(total_customer_sales) AS avg_sales_per_customer
FROM (
SELECT cust_id, SUM(sales) AS total_customer_sales
FROM orders
GROUP BY cust_id
) AS customer_totals;

-- Ex 2: Percentage of total sales using nested inline scalar evaluation.
SELECT order_id, CAST(sales / overall_total * 100.0 AS DECIMAL(10,2)) AS pct_of_total
FROM (
SELECT order_id, sales, (SELECT SUM(sales) FROM orders) AS overall_total
FROM orders
) AS s;

-- Ex 3: Multi-level nested subquery (Outer filter based on average of aggregated customer totals).
SELECT o.order_id, o.cust_id, o.sales
FROM orders o
WHERE o.sales > (
SELECT AVG(customer_spending.total_sales)
FROM (
SELECT cust_id, SUM(sales) AS total_sales
FROM orders
GROUP BY cust_id
) AS customer_spending
);

-- =====================================================================================================================
-- 8. JOINING DERIVED TABLES
-- Joining dynamic aggregated result sets to primary entities.
-- =====================================================================================================================

-- Ex 1: Attaching aggregate metrics directly to line item orders.
SELECT
o.order_id,
o.cust_id,
o.sales,
c.total_cust_spend
FROM orders o
JOIN (
SELECT cust_id, SUM(sales) AS total_cust_spend
FROM orders
GROUP BY cust_id
) c ON o.cust_id = c.cust_id;

-- =====================================================================================================================