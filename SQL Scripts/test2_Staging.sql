USE DataCo_Staging;

SELECT COUNT(*) AS StagingCount FROM dbo.Stg_MainData;

SELECT COUNT(DISTINCT [OrderId]) AS DistinctOrders,
        COUNT(DISTINCT [OrderItemId]) AS DistinctOrderItems
FROM dbo.Stg_MainData;


USE DataCo_Staging;
GO

SELECT TOP 20
    OrderItemID,
    COUNT(*) AS Cnt
FROM dbo.Stg_MainData
GROUP BY OrderItemID
HAVING COUNT(*) > 1
ORDER BY Cnt DESC;

USE DataCo_DW;
GO

SELECT TOP 20
    OrderItemID,
    COUNT(*) AS Cnt
FROM dbo.FactOrderItem
GROUP BY OrderItemID
HAVING COUNT(*) > 1
ORDER BY Cnt DESC;

USE DataCo_Staging;
GO

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OrderItemID) AS DistinctOrderItems,
    COUNT(*) - COUNT(DISTINCT OrderItemID) AS ExtraRows
FROM dbo.Stg_MainData;


USE DataCo_Staging;
GO

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OrderID) AS DistinctOrders,
    COUNT(DISTINCT OrderItemID) AS DistinctOrderItems,
    COUNT(DISTINCT CustomerID) AS DistinctCustomers,
    COUNT(DISTINCT ProductCardID) AS DistinctProducts
FROM dbo.Stg_MainData;

USE DataCo_Staging;
GO

SELECT TOP 20
    OrderItemID,
    COUNT(DISTINCT OrderID) AS DistinctOrders,
    COUNT(DISTINCT CustomerID) AS DistinctCustomers,
    COUNT(DISTINCT ProductCardID) AS DistinctProducts,
    COUNT(*) AS TotalRows
FROM dbo.Stg_MainData
GROUP BY OrderItemID
HAVING COUNT(*) > 1
ORDER BY TotalRows DESC;

USE DataCo_Staging;
GO

SELECT TOP 20 *
FROM dbo.Stg_MainData
WHERE OrderItemID = 129716;


TRUNCATE TABLE dbo.Stg_MainData;
SELECT COUNT(*) FROM dbo.Stg_MainData;

USE DataCo_Staging;
GO

SELECT COUNT(*) AS TotalRows
FROM dbo.Stg_Description;

SELECT *
FROM dbo.Stg_Description;

USE DataCo_Staging;
GO

SELECT COUNT(*) AS TotalRows
FROM dbo.Stg_AccessLogs;


-- Fix duplication
USE DataCo_Staging;
GO

TRUNCATE TABLE dbo.Stg_MainData;
TRUNCATE TABLE dbo.Stg_Description;
TRUNCATE TABLE dbo.Stg_AccessLogs;


-- Check count
USE DataCo_Staging;
GO

SELECT 'Stg_MainData' AS TableName, COUNT(*) AS 'RowCount' FROM dbo.Stg_MainData
UNION ALL
SELECT 'Stg_Description', COUNT(*) FROM dbo.Stg_Description
UNION ALL
SELECT 'Stg_AccessLogs', COUNT(*) FROM dbo.Stg_AccessLogs;