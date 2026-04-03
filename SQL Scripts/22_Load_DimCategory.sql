USE DataCo_DW;
GO

INSERT INTO dbo.DimCategory
(
    CategoryID,
    CategoryName
)
SELECT DISTINCT
    s.CategoryID,
    s.CategoryName
FROM DataCo_Staging.dbo.Stg_MainData s
WHERE s.CategoryID IS NOT NULL
    AND NOT EXISTS
    (
        SELECT 1
        FROM dbo.DimCategory c
        WHERE c.CategoryID = s.CategoryID
);
GO

SELECT 'DimCategory' AS TableName, COUNT(*) AS 'RowCount'
FROM dbo.DimCategory;
GO