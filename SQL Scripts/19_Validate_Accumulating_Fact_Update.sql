USE DataCo_DW;
GO

SELECT TOP 20
    OrderItemID,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NOT NULL
ORDER BY OrderItemID;
GO

SELECT COUNT(*) AS UpdatedRows
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NOT NULL
  AND accm_txn_complete_time IS NOT NULL
  AND txn_process_time_hours IS NOT NULL;
GO

SELECT TOP 20
    OrderItemID,
    DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time) AS RecalculatedHours,
    txn_process_time_hours
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NOT NULL
  AND accm_txn_complete_time IS NOT NULL;
GO