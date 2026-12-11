CREATE DATABASE retail;

USE retail;

CREATE TABLE customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE suppliers (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName VARCHAR(100) NOT NULL,
    ContactEmail VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE logisticshubs (
    HubID INT IDENTITY(1,1) PRIMARY KEY,
    HubName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Country VARCHAR(50)
);

INSERT INTO customers (FullName, Email, City, Country) VALUES
('Alice Smith', 'alice@example.com', 'Seattle', 'USA'),
('Bob Jones', 'bob@example.com', 'London', 'UK'),
('Charlie Brown', 'charlie@example.com', 'Toronto', 'Canada'),
('Diana Prince', 'diana@example.com', 'Seattle', 'USA'),
('Evan Wright', NULL, 'Tokyo', 'Japan');



INSERT INTO suppliers (CompanyName, ContactEmail, City, Country) VALUES
('Acme Logistics', 'info@acme.com', 'London', 'UK'),
('Global Trade Co', 'sales@globaltrade.com', 'Seattle', 'USA'),
('Pacific Imports', 'contact@pacific.com', 'Tokyo', 'Japan'),
('Northern Goods', 'support@northerngoods.com', 'Berlin', 'Germany');

INSERT INTO logisticshubs (HubName, City, Country) VALUES
('West Coast Hub', 'Seattle', 'USA'),
('UK Distribution Center', 'London', 'UK'),
('EU Warehouse', 'Berlin', 'Germany'),
('LatAm Depot', 'São Paulo', 'Brazil');


-- Combined list of distinct cities across all three entities (removes duplicates)
SELECT City, Country FROM customers
UNION
SELECT CITY, COUNTRY FROM CUSTOMERS
UNION
SELECT CITY, COUNTRY FROM SUPPLIERS
UNION
SELECT CITY, COUNTRY FROM LOGISTICSHUBS


-- All location records preserved including duplicates
SELECT CITY, COUNTRY FROM customers
UNION ALL
SELECT CITY, COUNTRY FROM suppliers
UNION ALL
SELECT CITY, COUNTRY FROM logisticshubs


-- Find cities where we have both active customers and operational suppliers.
SELECT CITY, COUNTRY FROM customers
INTERSECT
SELECT CITY, COUNTRY FROM suppliers


-- Find cities where we have customers but no supplier presence.
SELECT CITY, COUNTRY FROM CUSTOMERS
EXCEPT
SELECT CITY, COUNTRY FROM suppliers


-- All Customer cities PLUS any cities shared by both Suppliers and Hubs.
-- In T-SQL, INTERSECT has higher operator precedence than UNION.
-- Even though UNION appears first visually, SQL Server evaluates 
-- (Suppliers INTERSECT LogisticsHubs) first, and then performs a UNION 
-- between Customers and that intersected subset.
SELECT City, Country FROM CUSTOMERS
UNION
SELECT CITY, COUNTRY FROM SUPPLIERS
INTERSECT
SELECT CITY, COUNTRY FROM LOGISTICSHUBS


-- Only cities that exist in LogisticsHubs AND also host a Customer or Supplier.
-- Parentheses force T-SQL to execute (Customers UNION Suppliers) first.
-- SQL Server builds a complete distinct list of all Customer and Supplier 
-- cities, and then calculates the INTERSECT between that combined set and LogisticsHubs.
(
   SELECT City, Country FROM customers
    UNION
    SELECT CITY, COUNTRY FROM suppliers
)
INTERSECT
SELECT CITY, COUNTRY FROM logisticshubs








