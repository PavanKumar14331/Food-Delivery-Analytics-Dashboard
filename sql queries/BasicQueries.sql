--TotalCustomers
SELECT COUNT(*) AS TotalCustomers
FROM Customers;

--TotalRestaurants
SELECT COUNT(*) AS TotalRestaurants
FROM Restaurants;

--TotalOrders
SELECT COUNT(*) AS TotalOrders
FROM Orders;

--TotalRevenue
SELECT SUM(FinalAmount) AS TotalRevenue
FROM Orders;

--AverageOrderValue
SELECT AVG(FinalAmount) AS AverageOrderValue
FROM Orders;

--HighestOrder
SELECT MAX(FinalAmount) AS HighestOrder
FROM Orders;

--LowestOrder
SELECT MIN(FinalAmount) AS LowestOrder
FROM Orders;

--DeliveredOrders
SELECT COUNT(*) AS DeliveredOrders
FROM Orders
WHERE OrderStatus='Delivered';

--Cancelled Orders
SELECT COUNT(*) AS CancelledOrders
FROM Orders
WHERE OrderStatus='Cancelled';

--Orders Per Status
SELECT
OrderStatus,
COUNT(*) AS TotalOrders
FROM Orders
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;

--Orders By City
SELECT
City,
COUNT(*) AS Customers
FROM Customers
GROUP BY City
ORDER BY Customers DESC;

--Restaurants By Cuisine
SELECT
CuisineType,
COUNT(*) AS Restaurants
FROM Restaurants
GROUP BY CuisineType
ORDER BY Restaurants DESC;

--Average Delivery Time
SELECT
AVG(DeliveryTimeMinutes) AS AverageDeliveryTime
FROM Orders;

--Maximum Delivery Time
SELECT
MAX(DeliveryTimeMinutes) AS MaxDeliveryTime
FROM Orders;

---Minimum Delivery Time
SELECT
MIN(DeliveryTimeMinutes) AS MinDeliveryTime
FROM Orders;

