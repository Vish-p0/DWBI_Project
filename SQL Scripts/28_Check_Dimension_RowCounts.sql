USE DataCo_DW;
GO

SELECT 'DimCustomer' AS TableName, COUNT(*) AS 'RowCount' FROM dbo.DimCustomer
UNION ALL
SELECT 'DimProduct', COUNT(*) FROM dbo.DimProduct
UNION ALL
SELECT 'DimCategory', COUNT(*) FROM dbo.DimCategory
UNION ALL
SELECT 'DimDepartment', COUNT(*) FROM dbo.DimDepartment
UNION ALL
SELECT 'DimShipping', COUNT(*) FROM dbo.DimShipping
UNION ALL
SELECT 'DimOrder', COUNT(*) FROM dbo.DimOrder
UNION ALL
SELECT 'DimDate', COUNT(*) FROM dbo.DimDate
UNION ALL
SELECT 'FactOrderItem', COUNT(*) FROM dbo.FactOrderItem;
GO