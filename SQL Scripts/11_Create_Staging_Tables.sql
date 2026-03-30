USE DataCo_Staging;
GO

-- Main dataset staging
IF OBJECT_ID('dbo.Stg_MainData', 'U') IS NOT NULL
    DROP TABLE dbo.Stg_MainData;

CREATE TABLE dbo.Stg_MainData
(
    OrderItemID INT,
    OrderID INT,
    CustomerID INT,
    ProductCardID INT,
    CategoryID INT,
    CategoryName VARCHAR(200),
    DepartmentID INT,
    DepartmentName VARCHAR(200),

    CustomerFname VARCHAR(100),
    CustomerLname VARCHAR(100),
    CustomerEmail VARCHAR(150),
    CustomerSegment VARCHAR(100),
    CustomerCity VARCHAR(100),
    CustomerState VARCHAR(100),
    CustomerCountry VARCHAR(100),
    CustomerZipcode VARCHAR(20),
    CustomerStreet VARCHAR(200),

    OrderDate DATETIME,
    ShippingDate DATETIME,

    Market VARCHAR(100),
    OrderCity VARCHAR(100),
    OrderState VARCHAR(100),
    OrderCountry VARCHAR(100),
    OrderRegion VARCHAR(100),
    OrderStatus VARCHAR(100),
    OrderZipcode VARCHAR(20),

    ShippingMode VARCHAR(100),
    DeliveryStatus VARCHAR(100),
    LateDeliveryRisk INT,
    DaysForShippingReal INT,
    DaysForShipmentScheduled INT,

    Sales DECIMAL(18,2),
    OrderItemQuantity INT,
    OrderItemDiscount DECIMAL(18,2),
    OrderItemDiscountRate DECIMAL(18,4),
    OrderItemProductPrice DECIMAL(18,2),
    OrderItemProfitRatio DECIMAL(18,4),
    BenefitPerOrder DECIMAL(18,2)
);
GO

-- Description file staging
CREATE TABLE dbo.Stg_Description
(
    FieldName VARCHAR(200),
    Description VARCHAR(MAX)
);
GO

-- Access logs staging
CREATE TABLE dbo.Stg_AccessLogs
(
    Product VARCHAR(200),
    Category VARCHAR(200),
    Date DATETIME,
    Month INT,
    Hour INT,
    Department VARCHAR(200),
    IP VARCHAR(100),
    URL VARCHAR(500)
);
GO


-- Fix truncate issue
USE DataCo_Staging;
GO

ALTER TABLE dbo.Stg_MainData
ALTER COLUMN CustomerZipcode VARCHAR(50);

ALTER TABLE dbo.Stg_MainData
ALTER COLUMN OrderZipcode VARCHAR(50);
GO


-- Fix issues
USE DataCo_Staging;
GO

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN URL VARCHAR(2000);
GO

USE DataCo_Staging;
GO

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN Product VARCHAR(500);

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN Category VARCHAR(300);

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN Department VARCHAR(300);
GO

USE DataCo_Staging;
GO

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN IP VARCHAR(255);
GO

USE DataCo_Staging;
GO

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN [Date] VARCHAR(100);

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN [Month] VARCHAR(50);

ALTER TABLE dbo.Stg_AccessLogs
ALTER COLUMN [Hour] VARCHAR(50);
GO