USE FoodDeliveryDB;
GO

SET NOCOUNT ON;

DECLARE @OrderID INT = 1001;

WHILE @OrderID <= 1300
BEGIN

    INSERT INTO OrderItems
    (
        OrderID,
        ItemID,
        Quantity,
        ItemPrice
    )
    VALUES
    (
        @OrderID,
        ((@OrderID-1001)%100)+1,
        1,
        200
    );

    INSERT INTO OrderItems
    (
        OrderID,
        ItemID,
        Quantity,
        ItemPrice
    )
    VALUES
    (
        @OrderID,
        (((@OrderID-1001)+20)%100)+1,
        2,
        150
    );

    SET @OrderID=@OrderID+1;

END

PRINT '600 Order Items Inserted Successfully';