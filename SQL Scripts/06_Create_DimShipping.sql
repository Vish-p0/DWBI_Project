USE DataCo_DW;
GO

IF OBJECT_ID('dbo.DimShipping', 'U') IS NOT NULL
    DROP TABLE dbo.DimShipping;
GO

CREATE TABLE dbo.DimShipping
(
    ShippingSK                  INT IDENTITY(1,1) NOT NULL PRIMARY KEY,

    DaysForShippingReal         INT NULL,
    DaysForShipmentScheduled    INT NULL,
    DeliveryStatus              VARCHAR(100) NULL,
    LateDeliveryRisk            INT NULL,
    ShippingMode                VARCHAR(100) NULL,

    InsertDate                  DATETIME NOT NULL DEFAULT GETDATE(),
    ModifiedDate                DATETIME NOT NULL DEFAULT GETDATE()
);
GO

--test
INSERT INTO dbo.DimShipping
(
    DaysForShippingReal,
    DaysForShipmentScheduled,
    DeliveryStatus,
    LateDeliveryRisk,
    ShippingMode
)
VALUES
(
    3,
    2,
    'Late delivery',
    1,
    'Standard Class'
);
GO

SELECT *
FROM dbo.DimShipping;
GO