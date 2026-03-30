USE DataCo_DW;
GO

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'FactOrderItem'
  AND COLUMN_NAME IN
  (
    'accm_txn_create_time',
    'accm_txn_complete_time',
    'txn_process_time_hours'
  );
GO

SELECT TOP 5 *
FROM dbo.FactOrderItem;
GO