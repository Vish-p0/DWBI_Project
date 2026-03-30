USE DataCo_DW;
GO

IF OBJECT_ID('dbo.DimCategory', 'U') IS NOT NULL
    DROP TABLE dbo.DimCategory;
GO

CREATE TABLE dbo.DimCategory
(
    CategorySK      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    CategoryID      INT NOT NULL,   -- business key from source
    CategoryName    VARCHAR(150) NULL,

    InsertDate      DATETIME NOT NULL DEFAULT GETDATE(),
    ModifiedDate    DATETIME NOT NULL DEFAULT GETDATE()
);
GO

CREATE INDEX IX_DimCategory_CategoryID
ON dbo.DimCategory(CategoryID);
GO

--Test
INSERT INTO dbo.DimCategory
(
    CategoryID,
    CategoryName
)
VALUES
(
    1,
    'Test Category'
);
GO

SELECT *
FROM dbo.DimCategory;
GO