USE NovaStoreDB;
GO

-- =============================================
-- 1. VIEW ALL TABLES
-- =============================================

SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
GO

-- =============================================
-- 2. PRODUCTS WITH CATEGORY NAMES (INNER JOIN)
-- =============================================

SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    p.Price,
    p.Stock
FROM Products p
INNER JOIN Categories c
    ON p.CategoryID = c.CategoryID;
GO

-- =============================================
-- 3. PRODUCTS WITH STOCK BELOW 20
-- =============================================

SELECT
    ProductID,
    ProductName,
    Stock
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;
GO

-- =============================================
-- 4. CUSTOMERS AND ORDER TOTALS (INNER JOIN)
-- =============================================

SELECT
    c.FirstName,
    c.LastName,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID;
GO

-- =============================================
-- 5. CUSTOMER PURCHASE DETAILS (MULTI-TABLE JOIN)
-- =============================================

SELECT
    c.FirstName,
    c.LastName,
    p.ProductName,
    od.UnitPrice,
    cat.CategoryName
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
INNER JOIN Products p
    ON od.ProductID = p.ProductID
INNER JOIN Categories cat
    ON p.CategoryID = cat.CategoryID;
GO

-- =============================================
-- 6. PRODUCT COUNT BY CATEGORY (LEFT JOIN)
-- =============================================

SELECT
    cat.CategoryName,
    COUNT(p.ProductID) AS ProductCount
FROM Categories cat
LEFT JOIN Products p
    ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryName;
GO

-- =============================================
-- 7. CUSTOMER REVENUE SUMMARY
-- =============================================

SELECT
    c.FirstName,
    c.LastName,
    SUM(o.TotalAmount) AS TotalRevenue
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
ORDER BY TotalRevenue DESC;
GO

-- =============================================
-- 8. DAYS SINCE EACH ORDER
-- =============================================

SELECT
    OrderID,
    OrderDate,
    DATEDIFF(DAY, OrderDate, GETDATE()) AS DaysSinceOrder
FROM Orders;
GO

-- =============================================
-- 9. PRODUCTS ABOVE AVERAGE PRICE (SUBQUERY)
-- =============================================

SELECT
    ProductID,
    ProductName,
    Price
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);
GO
