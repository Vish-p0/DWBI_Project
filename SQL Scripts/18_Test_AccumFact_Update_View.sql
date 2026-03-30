USE DataCo_Staging;
GO

SELECT TOP 20
    OrderItemID,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours
FROM dbo.vw_AccumFactOrderItemUpdate
ORDER BY OrderItemID;
GO