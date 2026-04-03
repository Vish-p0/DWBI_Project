USE DataCo_DW;
GO

INSERT INTO dbo.DimCustomer
(
    CustomerID,
    CustomerFname,
    CustomerLname,
    CustomerEmail,
    CustomerSegment,
    CustomerStreet,
    CustomerCity,
    CustomerState,
    CustomerCountry,
    CustomerZipcode,
    StartDate,
    EndDate,
    IsCurrent
)
SELECT DISTINCT
    s.CustomerID,
    s.CustomerFname,
    s.CustomerLname,
    s.CustomerEmail,
    s.CustomerSegment,
    s.CustomerStreet,
    s.CustomerCity,
    s.CustomerState,
    s.CustomerCountry,
    s.CustomerZipcode,
    GETDATE() AS StartDate,
    NULL AS EndDate,
    1 AS IsCurrent
FROM DataCo_Staging.dbo.Stg_MainData s
WHERE s.CustomerID IS NOT NULL
    AND NOT EXISTS
    (
        SELECT 1
        FROM dbo.DimCustomer c
        WHERE c.CustomerID = s.CustomerID
        AND c.IsCurrent = 1
);
GO

SELECT 'DimCustomer' AS TableName, COUNT(*) AS 'RowCount'
FROM dbo.DimCustomer;
GO