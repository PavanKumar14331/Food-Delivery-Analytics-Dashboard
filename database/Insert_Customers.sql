USE FoodDeliveryDB;
GO

SET NOCOUNT ON;

DECLARE @i INT = 1;

WHILE @i <= 500
BEGIN

    INSERT INTO Customers
    (
        FullName,
        Phone,
        Email,
        Gender,
        City,
        RegistrationDate
    )
    VALUES
    (
        CONCAT('Customer_', @i),

        CONCAT('9', RIGHT('000000000' + CAST(@i AS VARCHAR(9)),9)),

        CONCAT('customer', @i, '@gmail.com'),

        CASE
            WHEN @i % 2 = 0 THEN 'Male'
            ELSE 'Female'
        END,

        CASE @i % 10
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

        DATEADD(DAY,-ABS(CHECKSUM(NEWID()))%730,GETDATE())
    );

    SET @i=@i+1;

END

PRINT '500 Customers Inserted Successfully';

SELECT COUNT(*) AS TotalCustomers
FROM Customers;

select * from customers
