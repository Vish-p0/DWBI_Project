USE DataCo_DW;
GO

DELETE FROM dbo.FactOrderItem;
GO

DELETE FROM dbo.DimOrder;
GO

DELETE FROM dbo.DimShipping;
GO

DELETE FROM dbo.DimDepartment;
GO

DELETE FROM dbo.DimCategory;
GO

DELETE FROM dbo.DimProduct;
GO

DELETE FROM dbo.DimCustomer;
GO

SELECT COUNT(*) AS DimDateCount FROM dbo.DimDate;
SELECT COUNT(*) AS DimCustomerCount FROM dbo.DimCustomer;
SELECT COUNT(*) AS DimProductCount FROM dbo.DimProduct;
SELECT COUNT(*) AS DimCategoryCount FROM dbo.DimCategory;
SELECT COUNT(*) AS DimDepartmentCount FROM dbo.DimDepartment;
SELECT COUNT(*) AS DimShippingCount FROM dbo.DimShipping;
SELECT COUNT(*) AS DimOrderCount FROM dbo.DimOrder;
SELECT COUNT(*) AS FactOrderItemCount FROM dbo.FactOrderItem;
GO