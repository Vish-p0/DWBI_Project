USE DataCo_DW;
GO

/* DimCustomer */
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerFname    VARCHAR(100) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerLname    VARCHAR(100) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerEmail    VARCHAR(150) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerSegment  VARCHAR(100) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerStreet   VARCHAR(200) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerCity     VARCHAR(100) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerState    VARCHAR(100) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerCountry  VARCHAR(100) NULL;
ALTER TABLE dbo.DimCustomer ALTER COLUMN CustomerZipcode  VARCHAR(50)  NULL;
GO

/* DimProduct */
ALTER TABLE dbo.DimProduct ALTER COLUMN ProductName         VARCHAR(255) NULL;
ALTER TABLE dbo.DimProduct ALTER COLUMN ProductDescription  VARCHAR(MAX) NULL;
ALTER TABLE dbo.DimProduct ALTER COLUMN ProductStatus       VARCHAR(50)  NULL;
GO

/* DimCategory */
ALTER TABLE dbo.DimCategory ALTER COLUMN CategoryName VARCHAR(200) NULL;
GO

/* DimDepartment */
ALTER TABLE dbo.DimDepartment ALTER COLUMN DepartmentName VARCHAR(200) NULL;
GO

/* DimShipping */
ALTER TABLE dbo.DimShipping ALTER COLUMN DeliveryStatus VARCHAR(100) NULL;
ALTER TABLE dbo.DimShipping ALTER COLUMN ShippingMode   VARCHAR(100) NULL;
GO

/* DimOrder */
ALTER TABLE dbo.DimOrder ALTER COLUMN Market        VARCHAR(100) NULL;
ALTER TABLE dbo.DimOrder ALTER COLUMN OrderCity     VARCHAR(100) NULL;
ALTER TABLE dbo.DimOrder ALTER COLUMN OrderCountry  VARCHAR(100) NULL;
ALTER TABLE dbo.DimOrder ALTER COLUMN OrderRegion   VARCHAR(100) NULL;
ALTER TABLE dbo.DimOrder ALTER COLUMN OrderState    VARCHAR(100) NULL;
ALTER TABLE dbo.DimOrder ALTER COLUMN OrderStatus   VARCHAR(100) NULL;
ALTER TABLE dbo.DimOrder ALTER COLUMN OrderZipcode  VARCHAR(50)  NULL;
GO
