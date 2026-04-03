USE DataCo_DW;
GO

SELECT COUNT(*) AS FactRowCount
FROM dbo.FactOrderItem;
GO

SELECT TOP 20 OrderItemID
FROM dbo.FactOrderItem
ORDER BY OrderItemID;
GO