USE DataCo_DW;
GO

INSERT INTO dbo.DimShipping
(
    DaysForShippingReal,
    DaysForShipmentScheduled,
    DeliveryStatus,
    LateDeliveryRisk,
    ShippingMode
)
SELECT DISTINCT
    s.DaysForShippingReal,
    s.DaysForShipmentScheduled,
    s.DeliveryStatus,
    s.LateDeliveryRisk,
    s.ShippingMode
FROM DataCo_Staging.dbo.Stg_MainData s
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.DimShipping ds
    WHERE ISNULL(ds.DaysForShippingReal, -1) = ISNULL(s.DaysForShippingReal, -1)
        AND ISNULL(ds.DaysForShipmentScheduled, -1) = ISNULL(s.DaysForShipmentScheduled, -1)
        AND ISNULL(ds.DeliveryStatus, '') = ISNULL(s.DeliveryStatus, '')
        AND ISNULL(ds.LateDeliveryRisk, -1) = ISNULL(s.LateDeliveryRisk, -1)
        AND ISNULL(ds.ShippingMode, '') = ISNULL(s.ShippingMode, '')
);
GO

SELECT 'DimShipping' AS TableName, COUNT(*) AS 'RowCount'
FROM dbo.DimShipping;
GO