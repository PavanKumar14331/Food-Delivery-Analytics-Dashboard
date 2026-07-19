--Customer Order Details
USE FoodDeliveryDB;
GO

CREATE OR ALTER VIEW vw_CustomerOrders
AS
SELECT
    O.OrderID,
    C.FullName,
    C.City,
    O.OrderDate,
    O.FinalAmount,
    O.OrderStatus
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID;
GO

--Restaurant Revenue
CREATE OR ALTER VIEW vw_RestaurantRevenue
AS
SELECT
    R.RestaurantID,
    R.RestaurantName,
    SUM(O.FinalAmount) AS TotalRevenue
FROM Restaurants R
INNER JOIN Orders O
ON R.RestaurantID = O.RestaurantID
GROUP BY
    R.RestaurantID,
    R.RestaurantName;
GO

--Delivery Partner Performance
CREATE OR ALTER VIEW vw_DeliveryPerformance
AS
SELECT
    D.PartnerID,
    D.PartnerName,
    COUNT(O.OrderID) AS TotalDeliveries
FROM DeliveryPartners D
INNER JOIN Orders O
ON D.PartnerID = O.PartnerID
GROUP BY
    D.PartnerID,
    D.PartnerName;
GO

--Payment Summary
CREATE OR ALTER VIEW vw_PaymentSummary
AS
SELECT
    PaymentMethod,
    COUNT(*) AS TotalPayments,
    SUM(PaymentAmount) AS TotalAmount
FROM Payments
GROUP BY PaymentMethod;
GO

--Restaurant Ratings
CREATE OR ALTER VIEW vw_RestaurantRatings
AS
SELECT
    R.RestaurantID,
    R.RestaurantName,
    AVG(CAST(RV.Rating AS DECIMAL(3,2))) AS AverageRating
FROM Restaurants R
INNER JOIN Reviews RV
ON R.RestaurantID = RV.RestaurantID
GROUP BY
    R.RestaurantID,
    R.RestaurantName;
GO

