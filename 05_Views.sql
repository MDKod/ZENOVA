
USE NovaStoreDB;
GO

-- ORDER SUMMARY VIEW

CREATE OR ALTER VIEW vw_SiparisOzet
AS
SELECT
    o.OrderID,
    o.OrderDate,
    o.OrderStatus,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    c.Email,
    o.TotalAmount
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID;
GO

-- DISPLAY ORDER SUMMARY

SELECT * FROM vw_SiparisOzet;
GO
