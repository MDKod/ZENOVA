USE NovaStoreDB;
GO

SET XACT_ABORT ON;

BEGIN TRANSACTION;

DECLARE @NewOrders TABLE
(
    CustomerID INT PRIMARY KEY,
    OrderID INT
);

-- ADD FOUR NEW ORDERS AND CAPTURE GENERATED IDs

INSERT INTO Orders (CustomerID, OrderDate, OrderStatus, TotalAmount)
OUTPUT inserted.CustomerID, inserted.OrderID
INTO @NewOrders (CustomerID, OrderID)
VALUES
(1, '2026-12-03T10:30:00', 'Delivered', 1899.90),
(2, '2026-12-03T14:15:00', 'Shipped', 3499.90),
(3, '2026-12-04T11:00:00', 'Processing', 899.90),
(4, '2026-12-05T09:45:00', 'Pending', 649.90);

-- ADD ORDER DETAILS USING THE ACTUAL GENERATED ORDER IDs

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
SELECT
    n.OrderID,
    v.ProductID,
    v.Quantity,
    v.UnitPrice
FROM
(
    VALUES
    (1, 3, 1, 1899.90),
    (2, 7, 1, 3499.90),
    (3, 8, 1, 899.90),
    (4, 10, 1, 649.90)
) AS v(CustomerID, ProductID, Quantity, UnitPrice)
INNER JOIN @NewOrders n
    ON n.CustomerID = v.CustomerID;

COMMIT TRANSACTION;
GO
