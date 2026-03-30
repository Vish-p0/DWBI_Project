USE DataCo_DW;
GO

IF OBJECT_ID('dbo.FactOrderItem', 'U') IS NOT NULL
    DROP TABLE dbo.FactOrderItem;
GO

CREATE TABLE dbo.FactOrderItem
(
    FactOrderItemSK         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,

    OrderItemID             INT NOT NULL,   -- natural key / transaction grain

    OrderDateKey            INT NULL,
    ShippingDateKey         INT NULL,
    CustomerSK              INT NULL,
    ProductSK               INT NULL,
    CategorySK              INT NULL,
    DepartmentSK            INT NULL,
    ShippingSK              INT NULL,
    OrderSK                 INT NULL,

    BenefitPerOrder         DECIMAL(18,2) NULL,
    OrderItemDiscount       DECIMAL(18,2) NULL,
    OrderItemDiscountRate   DECIMAL(18,4) NULL,
    OrderItemProductPrice   DECIMAL(18,2) NULL,
    OrderItemProfitRatio    DECIMAL(18,4) NULL,
    OrderItemQuantity       INT NULL,
    Sales                   DECIMAL(18,2) NULL,

    accm_txn_create_time        DATETIME NULL,
    accm_txn_complete_time      DATETIME NULL,
    txn_process_time_hours      DECIMAL(18,2) NULL,

    InsertDate              DATETIME NOT NULL DEFAULT GETDATE(),
    ModifiedDate            DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Add foreign keys
ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_OrderDate
FOREIGN KEY (OrderDateKey) REFERENCES dbo.DimDate(DateKey);
GO

ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_ShippingDate
FOREIGN KEY (ShippingDateKey) REFERENCES dbo.DimDate(DateKey);
GO

ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_Customer
FOREIGN KEY (CustomerSK) REFERENCES dbo.DimCustomer(CustomerSK);
GO

ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_Product
FOREIGN KEY (ProductSK) REFERENCES dbo.DimProduct(ProductSK);
GO

ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_Category
FOREIGN KEY (CategorySK) REFERENCES dbo.DimCategory(CategorySK);
GO

ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_Department
FOREIGN KEY (DepartmentSK) REFERENCES dbo.DimDepartment(DepartmentSK);
GO

ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_Shipping
FOREIGN KEY (ShippingSK) REFERENCES dbo.DimShipping(ShippingSK);
GO

ALTER TABLE dbo.FactOrderItem
ADD CONSTRAINT FK_FactOrderItem_Order
FOREIGN KEY (OrderSK) REFERENCES dbo.DimOrder(OrderSK);
GO

-- Add index on natural key
CREATE INDEX IX_FactOrderItem_OrderItemID
ON dbo.FactOrderItem(OrderItemID);
GO


-- Test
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
VALUES
(
    9001,
    20150101,
    20150103,
    1,
    1,
    1,
    1,
    1,
    1,
    120.50,
    10.00,
    0.0500,
    200.00,
    0.2500,
    2,
    400.00,
    GETDATE(),
    NULL,
    NULL
);
GO

SELECT *
FROM dbo.FactOrderItem;
GO