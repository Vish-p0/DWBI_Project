USE DataCo_DW;
GO

IF OBJECT_ID('dbo.UpdateFactOrderItemAccum', 'P') IS NOT NULL
    DROP PROCEDURE dbo.UpdateFactOrderItemAccum;
GO

CREATE PROCEDURE dbo.UpdateFactOrderItemAccum
    @OrderItemID INT,
    @accm_txn_create_time DATETIME,
    @accm_txn_complete_time DATETIME,
    @txn_process_time_hours DECIMAL(18,2)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.FactOrderItem
    SET
        accm_txn_create_time = @accm_txn_create_time,
        accm_txn_complete_time = @accm_txn_complete_time,
        txn_process_time_hours = @txn_process_time_hours,
        ModifiedDate = GETDATE()
    WHERE OrderItemID = @OrderItemID;
END;
GO