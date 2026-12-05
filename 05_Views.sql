
USE NovaStoreDB;
GO

-- ORDER DETAIL VIEW
-- Customer Name, Order Date, Product Name and Quantity

CREATE OR ALTER VIEW dbo.vw_SiparisOzet
AS
SELECT
    c.FirstName + ' ' + c.LastName AS CustomerName,
    o.OrderDate,
    p.ProductName,
    od.Quantity
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
INNER JOIN Products p
    ON od.ProductID = p.ProductID;
GO

-- DISPLAY ORDER DETAILS

SELECT *
FROM dbo.vw_SiparisOzet;
GO
