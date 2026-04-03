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