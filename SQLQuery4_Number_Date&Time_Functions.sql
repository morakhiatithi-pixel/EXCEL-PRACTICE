CREATE DATABASE [event];

USE [event];

CREATE TABLE EventLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EventName VARCHAR(100) NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    DiscountRate DECIMAL(5, 4) NOT NULL,
    CreatedDateTime DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);

INSERT INTO EventLog (EventName, Amount, DiscountRate, CreatedDateTime)
VALUES 
    ('Software Purchase', 149.994, 0.153, '2026-03-15 08:30:45.123'),
    ('Hardware Upgrade', -1250.508, 0.057, '2026-06-20 14:15:00.000'),
    ('Cloud Subscription', 49.001, 0.200, '2026-10-01 22:45:10.500');

SELECT *
FROM EventLog;

-- NUMERIC FUNCTIONS

SELECT
LogID,
EventName,
Amount AS OriginalAmount,
ABS(Amount) AS AbosoluteAmount,
Round(Amount, 2) AS RoundedAmount,
CEILING(Amount)AS CeilingVal,
FLOOR(Amount) AS FloorVal,
POWER(Amount, 2) AS AmountSquared,
POWER(ABS(Amount), 1.0/2.0) AS SquareRootAmount
FROM EventLog;

SELECT 
    ROUND(149.994, 2)    AS Rounded_Default1,
    ROUND(149.998, 2)    AS Rounded_Default2;

     -- 1. Default / 0: Standard Rounding
   SELECT
    ROUND(149.994, 2, 0) AS Rounded_Explicit1,
    ROUND(149.998, 2, 0) AS Rounded_Explicit2;

    -- 2. Non-zero (1): Truncation
   SELECT
    ROUND(149.994, 2, 1) AS Truncated1,
    ROUND(149.998, 2, 1) AS Truncated2;

-- DATE/TIME FUNCTIONS

SELECT
    LogID,
    EventName,
    GETDATE() CurrentDateTime,
    CAST(GETDATE() AS DATE) AS CurrentDateOnly,
    CAST(GETDATE() AS TIME) AS CurrentTimeOnly,
    CreatedDateTime,
    YEAR(CreatedDateTime) AS EventYear,
    MONTH(CreatedDateTime) AS EventMonth,
    DAY(CreatedDateTime) AS EventDay,            
    DATEPART(quarter, CreatedDateTime) AS Quarter,
    DATENAME(month, CreatedDateTime) AS MonthName,
    FORMAT(CreatedDateTime, 'MMM') AS AbbrMonth,
    DATENAME(weekday, CreatedDateTime) AS DayName,
    DATEADD(month, 3, CreatedDateTime) AS AddedThreeMonths,
    DATEDIFF(day, CreatedDateTime, GETDATE()) AS DaysSinceEvent
FROM EventLog;

