---Customers with More Than 2 Orders
WITH CustomerOrders AS
(
    SELECT
        CustomerID,
        COUNT(OrderID) AS TotalOrders
    FROM Orders
    GROUP BY CustomerID
)
SELECT
    C.CustomerID,
    CU.FullName,
    C.TotalOrders
FROM CustomerOrders C
JOIN Customers CU
ON C.CustomerID = CU.CustomerID
WHERE C.TotalOrders > 2
ORDER BY C.TotalOrders DESC;

---Restaurant Revenue
WITH RestaurantRevenue AS
(
    SELECT
        RestaurantID,
        SUM(FinalAmount) AS Revenue
    FROM Orders
    GROUP BY RestaurantID
)
SELECT
    R.RestaurantName,
    RR.Revenue
FROM RestaurantRevenue RR
JOIN Restaurants R
ON RR.RestaurantID = R.RestaurantID
ORDER BY RR.Revenue DESC;

--Average Order Value Per Customer
WITH CustomerAverage AS
(
    SELECT
        CustomerID,
        AVG(FinalAmount) AS AvgAmount
    FROM Orders
    GROUP BY CustomerID
)
SELECT
    C.FullName,
    CA.AvgAmount
FROM CustomerAverage CA
JOIN Customers C
ON CA.CustomerID = C.CustomerID
ORDER BY CA.AvgAmount DESC;

--Delivered Orders Only
WITH DeliveredOrders AS
(
    SELECT *
    FROM Orders
    WHERE OrderStatus = 'Delivered'
)
SELECT
    COUNT(*) AS DeliveredCount
FROM DeliveredOrders;

--Customers Above Average Spending
WITH CustomerTotal AS
(
    SELECT
        CustomerID,
        SUM(FinalAmount) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
),
AverageSpent AS
(
    SELECT AVG(TotalSpent) AS AvgSpent
    FROM CustomerTotal
)
SELECT
    C.FullName,
    CT.TotalSpent
FROM CustomerTotal CT
JOIN Customers C
ON CT.CustomerID = C.CustomerID
CROSS JOIN AverageSpent A
WHERE CT.TotalSpent > A.AvgSpent
ORDER BY CT.TotalSpent DESC;

--Orders Per City
WITH CityOrders AS
(
    SELECT
        C.City,
        COUNT(O.OrderID) AS TotalOrders
    FROM Customers C
    JOIN Orders O
    ON C.CustomerID = O.CustomerID
    GROUP BY C.City
)
SELECT *
FROM CityOrders
ORDER BY TotalOrders DESC;

--Restaurants With More Than Average Revenue
WITH RestaurantRevenue AS
(
    SELECT
        RestaurantID,
        SUM(FinalAmount) AS Revenue
    FROM Orders
    GROUP BY RestaurantID
)
SELECT
    R.RestaurantName,
    RR.Revenue
FROM RestaurantRevenue RR
JOIN Restaurants R
ON RR.RestaurantID = R.RestaurantID
WHERE RR.Revenue >
(
    SELECT AVG(Revenue)
    FROM RestaurantRevenue
)
ORDER BY RR.Revenue DESC;

--Top 5 Customers
WITH CustomerSpending AS
(
    SELECT
        CustomerID,
        SUM(FinalAmount) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
)
SELECT TOP 5
    C.FullName,
    CS.TotalSpent
FROM CustomerSpending CS
JOIN Customers C
ON CS.CustomerID = C.CustomerID
ORDER BY CS.TotalSpent DESC;