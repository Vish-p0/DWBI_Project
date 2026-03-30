USE DataCo_DW;
GO

IF OBJECT_ID('dbo.DimDepartment', 'U') IS NOT NULL
    DROP TABLE dbo.DimDepartment;
GO

CREATE TABLE dbo.DimDepartment
(
    DepartmentSK    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    DepartmentID    INT NOT NULL,   -- business key from source
    DepartmentName  VARCHAR(150) NULL,

    InsertDate      DATETIME NOT NULL DEFAULT GETDATE(),
    ModifiedDate    DATETIME NOT NULL DEFAULT GETDATE()
);
GO

CREATE INDEX IX_DimDepartment_DepartmentID
ON dbo.DimDepartment(DepartmentID);
GO

-- Test
INSERT INTO dbo.DimDepartment
(
    DepartmentID,
    DepartmentName
)
VALUES
(
    10,
    'Test Department'
);
GO

SELECT *
FROM dbo.DimDepartment;
GO