USE DataCo_DW;
GO

INSERT INTO dbo.DimProduct
(
    ProductCardID,
    ProductName,
    ProductDescription,
    ProductPrice,
    ProductStatus
)
SELECT DISTINCT
    s.ProductCardID,
    NULL AS ProductName,
    NULL AS ProductDescription,
    s.OrderItemProductPrice AS ProductPrice,
    NULL AS ProductStatus
FROM DataCo_Staging.dbo.Stg_MainData s
WHERE s.ProductCardID IS NOT NULL
    AND NOT EXISTS
    (
        SELECT 1
        FROM dbo.DimProduct p
        WHERE p.ProductCardID = s.ProductCardID
);
GO

SELECT 'DimProduct' AS TableName, COUNT(*) AS 'RowCount'
FROM dbo.DimProduct;
GO