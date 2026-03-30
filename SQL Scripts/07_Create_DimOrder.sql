USE DataCo_DW;
GO

IF OBJECT_ID('dbo.DimOrder', 'U') IS NOT NULL
    DROP TABLE dbo.DimOrder;
GO

CREATE TABLE dbo.DimOrder
(
    OrderSK         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    OrderID         INT NOT NULL,   -- business key from source

    Market          VARCHAR(100) NULL,
    OrderCity       VARCHAR(100) NULL,
    OrderCountry    VARCHAR(100) NULL,
    OrderRegion     VARCHAR(100) NULL,
    OrderState      VARCHAR(100) NULL,
    OrderStatus     VARCHAR(100) NULL,
    OrderZipcode    VARCHAR(20) NULL,

    InsertDate      DATETIME NOT NULL DEFAULT GETDATE(),
    ModifiedDate    DATETIME NOT NULL DEFAULT GETDATE()
);
GO

CREATE INDEX IX_DimOrder_OrderID
ON dbo.DimOrder(OrderID);
GO

-- Test
INSERT INTO dbo.DimOrder
(
    OrderID,
    Market,
    OrderCity,
    OrderCountry,
    OrderRegion,
    OrderState,
    OrderStatus,
    OrderZipcode
)
VALUES
(
    5001,
    'Pacific Asia',
    'Colombo',
    'Sri Lanka',
    'South Asia',
    'Western',
    'COMPLETE',
    '10100'
);
GO

SELECT *
FROM dbo.DimOrder;
GO