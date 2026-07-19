USE FoodDeliveryDB;
GO

INSERT INTO Reviews
(
OrderID,
CustomerID,
RestaurantID,
Rating,
ReviewText,
ReviewDate
)

SELECT TOP 150

OrderID,

CustomerID,

RestaurantID,

(OrderID%5)+1,

CASE

WHEN OrderID%5=0 THEN 'Excellent Food'

WHEN OrderID%5=1 THEN 'Good Service'

WHEN OrderID%5=2 THEN 'Average Experience'

WHEN OrderID%5=3 THEN 'Late Delivery'

ELSE 'Highly Recommended'

END,

CAST(OrderDate AS DATE)

FROM Orders

ORDER BY OrderID;