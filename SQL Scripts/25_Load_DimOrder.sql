USE DataCo_DW;
GO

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
SELECT DISTINCT
    s.OrderID,
    s.Market,
    s.OrderCity,
    s.OrderCountry,
    s.OrderRegion,
    s.OrderState,
    s.OrderStatus,
    s.OrderZipcode
FROM DataCo_Staging.dbo.Stg_MainData s
WHERE s.OrderID IS NOT NULL
    AND NOT EXISTS
    (
        SELECT 1
        FROM dbo.DimOrder o
        WHERE o.OrderID = s.OrderID
);
GO

SELECT 'DimOrder' AS TableName, COUNT(*) AS 'RowCount'
FROM dbo.DimOrder;
GO