USE DataCo_Staging;
GO

IF OBJECT_ID('dbo.vw_AccumFactOrderItemUpdate', 'V') IS NOT NULL
    DROP VIEW dbo.vw_AccumFactOrderItemUpdate;
GO

CREATE VIEW dbo.vw_AccumFactOrderItemUpdate
AS
SELECT
    OrderItemID,
    CAST(OrderDate AS DATETIME) AS accm_txn_create_time,
    CAST(ShippingDate AS DATETIME) AS accm_txn_complete_time,
    DATEDIFF(HOUR,
        CAST(OrderDate AS DATETIME),
        CAST(ShippingDate AS DATETIME)
    ) AS txn_process_time_hours
FROM dbo.Stg_MainData
WHERE OrderItemID IS NOT NULL
  AND OrderDate IS NOT NULL
  AND ShippingDate IS NOT NULL;
GO

SELECT TOP 10 *
FROM dbo.vw_AccumFactOrderItemUpdate;
GO