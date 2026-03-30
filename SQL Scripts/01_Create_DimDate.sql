USE DataCo_DW;
GO

IF OBJECT_ID('dbo.DimDate', 'U') IS NOT NULL
    DROP TABLE dbo.DimDate;
GO

CREATE TABLE dbo.DimDate
(
    DateKey         INT         NOT NULL PRIMARY KEY,   -- yyyymmdd
    FullDate        DATE        NOT NULL,
    DayNumber       TINYINT     NOT NULL,
    MonthNumber     TINYINT     NOT NULL,
    MonthName       VARCHAR(20) NOT NULL,
    QuarterNumber   TINYINT     NOT NULL,
    YearNumber      INT         NOT NULL,
    DayName         VARCHAR(20) NOT NULL,
    WeekOfYear      TINYINT     NOT NULL,
    IsWeekend       BIT         NOT NULL
);
GO

USE DataCo_DW;
GO

DECLARE @StartDate DATE = '2015-01-01';
DECLARE @EndDate   DATE = '2018-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO dbo.DimDate
    (
        DateKey,
        FullDate,
        DayNumber,
        MonthNumber,
        MonthName,
        QuarterNumber,
        YearNumber,
        DayName,
        WeekOfYear,
        IsWeekend
    )
    VALUES
    (
        CAST(CONVERT(VARCHAR(8), @StartDate, 112) AS INT),
        @StartDate,
        DAY(@StartDate),
        MONTH(@StartDate),
        DATENAME(MONTH, @StartDate),
        DATEPART(QUARTER, @StartDate),
        YEAR(@StartDate),
        DATENAME(WEEKDAY, @StartDate),
        DATEPART(WEEK, @StartDate),
        CASE 
            WHEN DATENAME(WEEKDAY, @StartDate) IN ('Saturday', 'Sunday') THEN 1
            ELSE 0
        END
    );

    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END
GO


-- Verification
SELECT TOP 10 *
FROM dbo.DimDate
ORDER BY FullDate;
GO

SELECT
    MIN(FullDate) AS MinDate,
    MAX(FullDate) AS MaxDate,
    COUNT(*) AS TotalRows
FROM dbo.DimDate;
GO