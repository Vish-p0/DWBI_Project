USE DataCo_DW;
GO

PRINT '=== VALIDATE ACCUMULATING FACT UPDATE ===';

------------------------------------------------------------
-- 1. Total fact rows
SELECT COUNT(*) AS TotalFactRows
FROM dbo.FactOrderItem;
GO

------------------------------------------------------------
-- 2. Rows successfully updated
SELECT COUNT(*) AS UpdatedRows
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NOT NULL
  AND accm_txn_complete_time IS NOT NULL
  AND txn_process_time_hours IS NOT NULL;
GO

------------------------------------------------------------
-- 3. Rows with missing accumulating values
SELECT COUNT(*) AS MissingUpdates
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NULL
  OR accm_txn_complete_time IS NULL
  OR txn_process_time_hours IS NULL;
GO

------------------------------------------------------------
-- 4. Sample updated rows
SELECT TOP 20
    FactOrderItemSK,
    OrderItemID,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NOT NULL
ORDER BY FactOrderItemSK;
GO

------------------------------------------------------------
-- 5. Validate hour calculation
SELECT TOP 20
    FactOrderItemSK,
    OrderItemID,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours,
    DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time) AS ExpectedHours,
    CASE
        WHEN txn_process_time_hours = DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time)
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS ValidationStatus
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NOT NULL
ORDER BY FactOrderItemSK;
GO

------------------------------------------------------------
-- 6. Show only mismatches, if any
SELECT
    FactOrderItemSK,
    OrderItemID,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours,
    DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time) AS ExpectedHours
FROM dbo.FactOrderItem
WHERE accm_txn_create_time IS NOT NULL
  AND accm_txn_complete_time IS NOT NULL
  AND txn_process_time_hours <> DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time);
GO

------------------------------------------------------------
-- 7. Summary
SELECT
    COUNT(*) AS TotalRows,
    SUM(CASE
            WHEN accm_txn_create_time IS NOT NULL
            AND accm_txn_complete_time IS NOT NULL
            AND txn_process_time_hours IS NOT NULL
            THEN 1 ELSE 0
        END) AS FullyUpdatedRows,
    SUM(CASE
            WHEN accm_txn_create_time IS NULL
              OR accm_txn_complete_time IS NULL
              OR txn_process_time_hours IS NULL
            THEN 1 ELSE 0
        END) AS IncompleteRows,
    SUM(CASE
            WHEN accm_txn_create_time IS NOT NULL
            AND accm_txn_complete_time IS NOT NULL
            AND txn_process_time_hours = DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time)
            THEN 1 ELSE 0
        END) AS CorrectHourCalculations,
    SUM(CASE
            WHEN accm_txn_create_time IS NOT NULL
            AND accm_txn_complete_time IS NOT NULL
            AND txn_process_time_hours <> DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time)
            THEN 1 ELSE 0
        END) AS IncorrectHourCalculations
FROM dbo.FactOrderItem;
GO

PRINT '=== ACCUMULATING FACT VALIDATION COMPLETE ===';