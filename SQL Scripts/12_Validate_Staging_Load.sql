USE DataCo_Staging;
GO

PRINT '=== STAGING LOAD VALIDATION ===';

-- 1. Row counts for all staging tables
SELECT 'Stg_MainData' AS TableName, COUNT(*) AS RowCount FROM dbo.Stg_MainData
UNION ALL
SELECT 'Stg_Description', COUNT(*) FROM dbo.Stg_Description
UNION ALL
SELECT 'Stg_AccessLogs', COUNT(*) FROM dbo.Stg_AccessLogs;

PRINT '--- Expected:';
PRINT 'MainData ≈ 180,519';
PRINT 'Description ≈ 52';
PRINT 'AccessLogs ≈ 469,977';

------------------------------------------------------

-- 2. Check if tables are empty
IF EXISTS (SELECT 1 FROM dbo.Stg_MainData)
    PRINT 'Stg_MainData loaded successfully';
ELSE
    PRINT 'ERROR: Stg_MainData is empty';

IF EXISTS (SELECT 1 FROM dbo.Stg_Description)
    PRINT 'Stg_Description loaded successfully';
ELSE
    PRINT 'ERROR: Stg_Description is empty';

IF EXISTS (SELECT 1 FROM dbo.Stg_AccessLogs)
    PRINT 'Stg_AccessLogs loaded successfully';
ELSE
    PRINT 'ERROR: Stg_AccessLogs is empty';

------------------------------------------------------

-- 3. Quick preview of data
SELECT TOP 5 * FROM dbo.Stg_MainData;
SELECT TOP 5 * FROM dbo.Stg_Description;
SELECT TOP 5 * FROM dbo.Stg_AccessLogs;

------------------------------------------------------

-- 4. Basic duplicate check (quick)
SELECT 
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OrderItemID) AS DistinctOrderItems
FROM dbo.Stg_MainData;

PRINT 'If TotalRows = DistinctOrderItems → No duplicates';

PRINT '=== STAGING LOAD VALIDATION COMPLETE ===';