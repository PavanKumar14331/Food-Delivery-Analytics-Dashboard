USE FoodDeliveryDB;
GO

INSERT INTO Payments
(
OrderID,
PaymentMethod,
PaymentDate,
PaymentAmount
)

SELECT

OrderID,

CASE OrderID % 4

WHEN 0 THEN 'UPI'
WHEN 1 THEN 'Cash'
WHEN 2 THEN 'Card'
ELSE 'Wallet'

END,

OrderDate,

FinalAmount

FROM Orders;