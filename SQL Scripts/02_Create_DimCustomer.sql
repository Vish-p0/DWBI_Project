USE DataCo_DW;
GO

IF OBJECT_ID('dbo.DimCustomer', 'U') IS NOT NULL
    DROP TABLE dbo.DimCustomer;
GO

CREATE TABLE dbo.DimCustomer
(
    CustomerSK          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    CustomerID          INT NOT NULL,   -- business key from source

    CustomerFname       VARCHAR(100) NULL,
    CustomerLname       VARCHAR(100) NULL,
    CustomerEmail       VARCHAR(150) NULL,
    CustomerSegment     VARCHAR(100) NULL,

    CustomerStreet      VARCHAR(200) NULL,
    CustomerCity        VARCHAR(100) NULL,
    CustomerState       VARCHAR(100) NULL,
    CustomerCountry     VARCHAR(100) NULL,
    CustomerZipcode     VARCHAR(20) NULL,

    StartDate           DATETIME NOT NULL,
    EndDate             DATETIME NULL,
    IsCurrent           BIT NOT NULL,

    InsertDate          DATETIME NOT NULL DEFAULT GETDATE(),
    ModifiedDate        DATETIME NOT NULL DEFAULT GETDATE()
);
GO

ALTER TABLE dbo.DimCustomer
ADD CONSTRAINT DF_DimCustomer_StartDate DEFAULT GETDATE() FOR StartDate;
GO

ALTER TABLE dbo.DimCustomer
ADD CONSTRAINT DF_DimCustomer_IsCurrent DEFAULT 1 FOR IsCurrent;
GO

CREATE INDEX IX_DimCustomer_CustomerID
ON dbo.DimCustomer(CustomerID);
GO

-- Test
INSERT INTO dbo.DimCustomer
(
    CustomerID,
    CustomerFname,
    CustomerLname,
    CustomerEmail,
    CustomerSegment,
    CustomerStreet,
    CustomerCity,
    CustomerState,
    CustomerCountry,
    CustomerZipcode,
    StartDate,
    EndDate,
    IsCurrent
)
VALUES
(
    1,
    'Test',
    'Customer',
    'test@example.com',
    'Consumer',
    'No 1, Test Street',
    'Colombo',
    'Western',
    'Sri Lanka',
    '10100',
    GETDATE(),
    NULL,
    1
);
GO

SELECT * 
FROM dbo.DimCustomer;
GO