USE DataCo_DW;
GO

INSERT INTO dbo.FactOrderItem
(
    OrderItemID,
    OrderDateKey,
    ShippingDateKey,
    CustomerSK,
    ProductSK,
    CategorySK,
    DepartmentSK,
    ShippingSK,
    OrderSK,
    BenefitPerOrder,
    OrderItemDiscount,
    OrderItemDiscountRate,
    OrderItemProductPrice,
    OrderItemProfitRatio,
    OrderItemQuantity,
    Sales,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours
)
SELECT
    s.OrderItemID,
    od.DateKey AS OrderDateKey,
    sd.DateKey AS ShippingDateKey,
    dc.CustomerSK,
    dp.ProductSK,
    dcat.CategorySK,
    dd.DepartmentSK,
    ds.ShippingSK,
    dor.OrderSK,
    s.BenefitPerOrder,
    s.OrderItemDiscount,
    s.OrderItemDiscountRate,
    s.OrderItemProductPrice,
    s.OrderItemProfitRatio,
    s.OrderItemQuantity,
    s.Sales,
    NULL AS accm_txn_create_time,
    NULL AS accm_txn_complete_time,
    NULL AS txn_process_time_hours
FROM DataCo_Staging.dbo.Stg_MainData s
LEFT JOIN dbo.DimDate od
    ON od.FullDate = CAST(s.OrderDate AS DATE)
LEFT JOIN dbo.DimDate sd
    ON sd.FullDate = CAST(s.ShippingDate AS DATE)
LEFT JOIN dbo.DimCustomer dc
    ON dc.CustomerID = s.CustomerID
   AND dc.IsCurrent = 1
LEFT JOIN dbo.DimProduct dp
    ON dp.ProductCardID = s.ProductCardID
LEFT JOIN dbo.DimCategory dcat
    ON dcat.CategoryID = s.CategoryID
LEFT JOIN dbo.DimDepartment dd
    ON dd.DepartmentID = s.DepartmentID
LEFT JOIN dbo.DimShipping ds
    ON ISNULL(ds.DaysForShippingReal, -1) = ISNULL(s.DaysForShippingReal, -1)
    AND ISNULL(ds.DaysForShipmentScheduled, -1) = ISNULL(s.DaysForShipmentScheduled, -1)
    AND ISNULL(ds.DeliveryStatus, '') = ISNULL(s.DeliveryStatus, '')
    AND ISNULL(ds.LateDeliveryRisk, -1) = ISNULL(s.LateDeliveryRisk, -1)
    AND ISNULL(ds.ShippingMode, '') = ISNULL(s.ShippingMode, '')
LEFT JOIN dbo.DimOrder dor
    ON dor.OrderID = s.OrderID
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.FactOrderItem f
    WHERE f.OrderItemID = s.OrderItemID
);
GO

SELECT 'FactOrderItem' AS TableName, COUNT(*) AS 'RowCount'
FROM dbo.FactOrderItem;
GO