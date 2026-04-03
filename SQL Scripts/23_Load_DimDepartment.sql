USE DataCo_DW;
GO

INSERT INTO dbo.DimDepartment
(
    DepartmentID,
    DepartmentName
)
SELECT DISTINCT
    s.DepartmentID,
    s.DepartmentName
FROM DataCo_Staging.dbo.Stg_MainData s
WHERE s.DepartmentID IS NOT NULL
    AND NOT EXISTS
    (
        SELECT 1
        FROM dbo.DimDepartment d
        WHERE d.DepartmentID = s.DepartmentID
);
GO

SELECT 'DimDepartment' AS TableName, COUNT(*) AS 'RowCount'
FROM dbo.DimDepartment;
GO