--Customers Who Never Placed Any Order
SELECT
    C.CustomerID,
    C.FullName,
    C.City
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

--Restaurants With No Reviews
SELECT
    R.RestaurantID,
    R.RestaurantName
FROM Restaurants R
LEFT JOIN Reviews RV
ON R.RestaurantID = RV.RestaurantID
WHERE RV.ReviewID IS NULL;

--Customers Who Spent More Than Average
SELECT DISTINCT
    C.FullName,
    O.FinalAmount
FROM Customers C
JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.FinalAmount >
(
    SELECT AVG(FinalAmount)
    FROM Orders
)
ORDER BY O.FinalAmount DESC;

--Restaurant With Highest Revenue
SELECT
    RestaurantName
FROM Restaurants
WHERE RestaurantID =
(
    SELECT TOP 1 RestaurantID
    FROM Orders
    GROUP BY RestaurantID
    ORDER BY SUM(FinalAmount) DESC
);

--Highest Spending Customer
SELECT
    FullName
FROM Customers
WHERE CustomerID =
(
    SELECT TOP 1 CustomerID
    FROM Orders
    GROUP BY CustomerID
    ORDER BY SUM(FinalAmount) DESC
);

--Orders Above Average Delivery Time
SELECT
    OrderID,
    DeliveryTimeMinutes
FROM Orders
WHERE DeliveryTimeMinutes >
(
    SELECT AVG(DeliveryTimeMinutes)
    FROM Orders
);

--Restaurants With More Than 5 Orders
SELECT
    RestaurantName
FROM Restaurants
WHERE RestaurantID IN
(
    SELECT RestaurantID
    FROM Orders
    GROUP BY RestaurantID
    HAVING COUNT(*) > 5
);

--Customers From Same City As Customer_1
SELECT
    FullName,
    City
FROM Customers
WHERE City =
(
    SELECT City
    FROM Customers
    WHERE FullName = 'Customer_1'
);

--Orders Paid More Than Maximum Delivery Fee
SELECT
    OrderID,
    FinalAmount
FROM Orders
WHERE FinalAmount >
(
    SELECT MAX(DeliveryFee)
    FROM Orders
);

--Customers Who Used Coupons
SELECT
    FullName
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Orders
    WHERE CouponID IS NOT NULL
);

