USE FoodDeliveryDB;
GO

SET NOCOUNT ON;

DECLARE @i INT = 1;

WHILE @i <= 300
BEGIN

    INSERT INTO Orders
    (
        CustomerID,
        RestaurantID,
        PartnerID,
        CouponID,
        OrderDate,
        TotalAmount,
        DeliveryFee,
        FinalAmount,
        OrderStatus,
        PaymentStatus,
        DeliveryTimeMinutes
    )

    VALUES
    (
        -- Customers (2 to 501)
        FLOOR(RAND(CHECKSUM(NEWID())) * 500) + 2,

        -- Restaurants (1 to 100)
        FLOOR(RAND(CHECKSUM(NEWID())) * 100) + 1,

        -- Delivery Partner (1 to 30)
        FLOOR(RAND(CHECKSUM(NEWID())) * 30) + 1,

        -- Coupon (NULL or 1 to 10)
        CASE
            WHEN RAND(CHECKSUM(NEWID())) < 0.4
            THEN NULL
            ELSE FLOOR(RAND(CHECKSUM(NEWID())) * 10) + 1
        END,

        DATEADD(DAY,-ABS(CHECKSUM(NEWID())) % 180,GETDATE()),

        FLOOR(RAND(CHECKSUM(NEWID())) * 700) + 200,

        40,

        FLOOR(RAND(CHECKSUM(NEWID())) * 700) + 240,

        CASE FLOOR(RAND(CHECKSUM(NEWID())) * 4)

            WHEN 0 THEN 'Delivered'
            WHEN 1 THEN 'Cancelled'
            WHEN 2 THEN 'Preparing'
            ELSE 'Out for Delivery'

        END,

        CASE FLOOR(RAND(CHECKSUM(NEWID())) * 2)

            WHEN 0 THEN 'Paid'
            ELSE 'Pending'

        END,

        FLOOR(RAND(CHECKSUM(NEWID())) * 40) + 20

    );

    SET @i = @i + 1;

END

PRINT '300 Orders Inserted Successfully';
