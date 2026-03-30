USE DataCo_DW;
GO

IF OBJECT_ID('dbo.DimProduct', 'U') IS NOT NULL
    DROP TABLE dbo.DimProduct;
GO

CREATE TABLE dbo.DimProduct
(
    ProductSK           INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ProductCardID       INT NOT NULL,   -- business key from source

    ProductName         VARCHAR(255) NULL,
    ProductDescription  VARCHAR(MAX) NULL,
    ProductPrice        DECIMAL(18,2) NULL,
    ProductStatus       VARCHAR(50) NULL,

    InsertDate          DATETIME NOT NULL DEFAULT GETDATE(),
    ModifiedDate        DATETIME NOT NULL DEFAULT GETDATE()
);
GO

CREATE INDEX IX_DimProduct_ProductCardID
ON dbo.DimProduct(ProductCardID);
GO

-- Test
INSERT INTO dbo.DimProduct
(
    ProductCardID,
    ProductName,
    ProductDescription,
    ProductPrice,
    ProductStatus
)
VALUES
(
    1001,
    'Test Product',
    'Sample product record for structure validation',
    2500.00,
    'Available'
);
GO

SELECT *
FROM dbo.DimProduct;
GO


