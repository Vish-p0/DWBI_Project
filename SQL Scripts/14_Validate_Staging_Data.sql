USE DataCo_Staging;
GO

/* ================================
   1. Row Count Validation
================================ */

SELECT 'Stg_MainData' AS TableName, COUNT(*) AS 'RowCount' 
FROM dbo.Stg_MainData;

SELECT 'Stg_Metadata' AS TableName, COUNT(*) AS 'RowCount'  
FROM dbo.Stg_Description;

SELECT 'Stg_AccessLogs' AS TableName, COUNT(*) AS 'RowCount' 
FROM dbo.Stg_AccessLogs;


/* ================================
   2. Sample Data Check
================================ */

SELECT TOP 10 * FROM dbo.Stg_MainData;
SELECT TOP 10 * FROM dbo.Stg_Description;
SELECT TOP 10 * FROM dbo.Stg_AccessLogs;


/* ================================
   3. NULL Value Checks
================================ */

-- Main Data
SELECT COUNT(*) AS Null_OrderID
FROM dbo.Stg_MainData
WHERE [OrderId] IS NULL;

-- Metadata
SELECT COUNT(*) AS Null_Metadata
FROM dbo.Stg_Description
WHERE [FieldName] IS NULL;

-- Access Logs
SELECT COUNT(*) AS Null_Product
FROM dbo.Stg_AccessLogs
WHERE Product IS NULL;


/* ================================
   4. Duplicate Check (Main Fact Grain)
================================ */

SELECT [OrderItemID], COUNT(*) AS DuplicateCount
FROM dbo.Stg_MainData
GROUP BY [OrderItemID]
HAVING COUNT(*) > 1;


/* ================================
   5. Date Range Check
================================ */

SELECT 
    MIN([OrderDate]) AS Min_Order_Date,
    MAX([OrderDate]) AS Max_Order_Date
FROM dbo.Stg_MainData;


/* ================================
   6. Access Logs Data Check
================================ */

SELECT DISTINCT Month FROM dbo.Stg_AccessLogs;
SELECT DISTINCT Department FROM dbo.Stg_AccessLogs;