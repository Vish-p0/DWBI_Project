Use DataCo_DW;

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
SELECT 'FactOrder', COUNT(*) FROM dbo.FactOrderItem;