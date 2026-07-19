--Assign a unique row number based on highest order amount.
SELECT
    OrderID,
    CustomerID,
    FinalAmount,
    ROW_NUMBER() OVER(ORDER BY FinalAmount DESC) AS RowNum
FROM Orders;

--Rank orders based on Final Amount.
SELECT
    OrderID,
    FinalAmount,
    RANK() OVER(ORDER BY FinalAmount DESC) AS Ranking
FROM Orders;

--DENSE_RANK()
SELECT
    OrderID,
    FinalAmount,
    DENSE_RANK() OVER(ORDER BY FinalAmount DESC) AS DenseRanking
FROM Orders;

--ROW_NUMBER() with PARTITION BY
SELECT
    RestaurantID,
    OrderID,
    FinalAmount,
    ROW_NUMBER() OVER
    (
        PARTITION BY RestaurantID
        ORDER BY FinalAmount DESC
    ) AS RowNumber
FROM Orders;

--RANK() with PARTITION BY
SELECT
    RestaurantID,
    OrderID,
    FinalAmount,
    RANK() OVER
    (
        PARTITION BY RestaurantID
        ORDER BY FinalAmount DESC
    ) AS RankInRestaurant
FROM Orders;

--Running Total
SELECT
    OrderID,
    FinalAmount,

    SUM(FinalAmount)
    OVER
    (
        ORDER BY OrderID
    ) AS RunningTotal

FROM Orders;

--Running Average
SELECT
    OrderID,
    FinalAmount,

    AVG(FinalAmount)
    OVER
    (
        ORDER BY OrderID
    ) AS RunningAverage

FROM Orders;

--LAG() Compare current order with previous order.
SELECT
    OrderID,
    FinalAmount,

    LAG(FinalAmount)
    OVER
    (
        ORDER BY OrderID
    ) AS PreviousAmount

FROM Orders;

--LEAD()
SELECT
    OrderID,
    FinalAmount,
     LEAD(FinalAmount)
    OVER
    (
        ORDER BY OrderID
    ) AS NextAmount
FROM Orders;

--NTILE()
SELECT
    OrderID,
    FinalAmount,

    NTILE(4)
    OVER
    (
        ORDER BY FinalAmount DESC
    ) AS Quartile

FROM Orders;

