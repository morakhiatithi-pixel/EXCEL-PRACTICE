USE ecommerce;

--1. DIMENTION TABLE: product
CREATE TABLE [product](
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100) NOT NULL UNIQUE,
Category VARCHAR(50)NOT NULL,
Subcategory VARCHAR (50) NOT NULL,
[Status]VARCHAR(20) DEFAULT 'ACTIVE' CHECK (Status IN('Active', 'Discontinued', 'Out of Stock'))
);


--2. FACT TABLE: Sales
CREATE TABLE sales(
OrderID INT NOT NULL,
ProductID INT NOT NULL
REFERENCES [product](ProductID)
ON DELETE CASCADE
ON UPDATE CASCADE,
OverDate DATETIME DEFAULT GETDATE(),
Revenue DECIMAL(10, 2) CHECK (Revenue>=0.00)
);

-- ---------------------------------------------

INSERT INTO [product] (ProductID, ProductName, Category, Subcategory, [Status])
VALUES
(101, 'Ergonomic Mechanical Keyboard', 'Electronics', 'Peripherals', 'Active'),
(102, 'Ultrawide Gaming Monitor', 'Electronics', 'Monitors', 'Active'),
(103, 'Noise-Cancelling Headphones', 'Electronics', 'Audio', 'Out of Stock'),
(104, 'Adjustable standin desk', 'Furnitre', 'Office Furniture', 'Active'),
(105, 'Ergonomic mesh chair', 'Furniture', 'Office Furniture', 'Active'),
(106, 'USB-C Docking Station', 'Electronics', 'Peripherals', 'Discontinued'),
(107, '4k Webcam', 'Electronics', 'Peripherals', DEFAULT);


INSERT INTO sales
VALUES
(5001, 101, '2026-10-15 10:30:00', 129.99),
(5001, 103, '2026-10-15 10:30:00', 199.50),
(5002, 102, '2026-10-16 14:15:00', 450.00),
(5003, 104, DEFAULT, 650.00),
(5003, 105, DEFAULT, 320.00),
(5004, 106, '2026-10-18 09:00:00', 89.99),
(5005, 107, '2026-10-19 11:45:00', 75.00);

select * from [product]
select * from sales
select * from orders

TRUNCATE TABLE sales

-- Increase the character limit od ProductName
ALTER TABLE [product]



-- Add the column with a default value of 0
ALTER TABLE [product]
ADD IsFeatured INT;



-- Set 1 for Electronics
UPDATE [product]
SET IsFeatured = 1
WHERE Category <> 'Electronis';



-- Set 1 for everything else
UPDATE [product]
SET IsFeatured = 0
WHERE Category <> 'Electronis' OR Category IS NULL;



-- Change Data Type: Convert IsFeatured column from INT to BIT
--BIT (Binary Digit) is SQL Server's boolean data type; it stores 1 (TRUE), 0 (FALSE), or NULL.
ALTER TABLE [product]
ALTER COLUMN IsFeatured BIT;



-- Drop Column: Remove IsFeatured from the product table.
ALTER TABLE [product]
DROP COLUMN IsFeatured;


-- Rename Table: sales -> Orders
EXEC sp_rename 'sales', 'orders';



-- Rename Column
EXEC sp_rename 'orders.ProductID', 'ProID', 'COLUMN';



-- Update multiple columns simultaneously
UPDATE [product]
SET Category = 'Home Appliances',
      Status = 'Discontinued'
WHERE ProductID = 102;


-- ON DELTE CASCADE ON UPDATE CASCADE
-- Parent-to-Child only: Changes to the parent table automatically flow down to the child table via CASCADE.


-- Product 101 has sales records under OrderID 5001
SELECT * FROM [product] WHERE ProductID = 101;
SELECT * FROM orders WHERE ProductID = 101;



-- Change ProductID from 101 to 999
UPDATE [product]
SET ProductID = 999
WHERE ProductID = 101;




SELECT * FROM [product] WHERE ProductID = 999;
SELECT * FROM orders WHERE ProductID = 999;



-- Delete ProductID 999 from the parent table
DELETE FROM [product]
WHERE ProductID = 999;



-- Verify that both tables automatically removed the record
SELECT * FROM [product] WHERE ProductID = 999;
SELECT * FROM orders WHERE ProductID = 999;

-- -----------------------------------------------------------------------------