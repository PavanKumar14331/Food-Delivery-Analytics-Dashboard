USE FoodDeliveryDB;
GO

SET NOCOUNT ON;

DECLARE @i INT = 1;

WHILE @i <= 100
BEGIN

    INSERT INTO Restaurants
    (
        RestaurantName,
        CuisineType,
        City,
        Rating,
        OpeningTime,
        ClosingTime
    )

    VALUES
    (
        CONCAT('Restaurant_', @i),

        CASE (@i % 8)

            WHEN 0 THEN 'South Indian'
            WHEN 1 THEN 'North Indian'
            WHEN 2 THEN 'Chinese'
            WHEN 3 THEN 'Italian'
            WHEN 4 THEN 'Biryani'
            WHEN 5 THEN 'Fast Food'
            WHEN 6 THEN 'Bakery'
            ELSE 'Desserts'

        END,

        CASE (@i % 10)

            WHEN 0 THEN 'Hyderabad'
            WHEN 1 THEN 'Bangalore'
            WHEN 2 THEN 'Chennai'
            WHEN 3 THEN 'Mumbai'
            WHEN 4 THEN 'Delhi'
            WHEN 5 THEN 'Pune'
            WHEN 6 THEN 'Visakhapatnam'
            WHEN 7 THEN 'Vijayawada'
            WHEN 8 THEN 'Kolkata'
            ELSE 'Ahmedabad'

        END,

        CAST((3.5 + (ABS(CHECKSUM(NEWID())) % 15) / 10.0) AS DECIMAL(2,1)),

        '09:00',

        '23:00'

    );

    SET @i = @i + 1;

END

PRINT '100 Restaurants Inserted Successfully';