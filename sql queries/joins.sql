--Customer Order History
SELECT
    C.CustomerID,
    C.FullName,
    COUNT(O.OrderID) AS TotalOrders
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.FullName
ORDER BY TotalOrders DESC;

--Restaurant Revenue
SELECT
    R.RestaurantName,
    SUM(O.FinalAmount) AS TotalRevenue
FROM Restaurants R
INNER JOIN Orders O
ON R.RestaurantID = O.RestaurantID
GROUP BY R.RestaurantName
ORDER BY TotalRevenue DESC;

--Customer and Restaurant Details
SELECT
    O.OrderID,
    C.FullName,
    R.RestaurantName,
    O.FinalAmount,
    O.OrderStatus
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID
INNER JOIN Restaurants R
ON O.RestaurantID = R.RestaurantID
ORDER BY O.OrderID;

--Orders with Delivery Partner
SELECT
    O.OrderID,
    C.FullName,
    D.PartnerName,
    O.OrderStatus
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID
INNER JOIN DeliveryPartners D
ON O.PartnerID = D.PartnerID;

--Orders with Payment Method
SELECT
    O.OrderID,
    C.FullName,
    P.PaymentMethod,
    P.PaymentAmount
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID
INNER JOIN Payments P
ON O.OrderID = P.OrderID;

--Restaurant Average Rating
SELECT
    R.RestaurantName,
    AVG(CAST(REV.Rating AS DECIMAL(3,2))) AS AverageRating
FROM Restaurants R
INNER JOIN Reviews REV
ON R.RestaurantID = REV.RestaurantID
GROUP BY R.RestaurantName
ORDER BY AverageRating DESC;

--Customers Using Coupons
SELECT
    C.FullName,
    O.OrderID,
    CP.CouponCode
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID
INNER JOIN Coupons CP
ON O.CouponID = CP.CouponID;

--Delivery Partner Performance
SELECT
    D.PartnerName,
    COUNT(O.OrderID) AS TotalDeliveries
FROM DeliveryPartners D
INNER JOIN Orders O
ON D.PartnerID = O.PartnerID
GROUP BY D.PartnerName
ORDER BY TotalDeliveries DESC;
