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
-- 3. CUSTOMERS AND THEIR ORDERS (INNER JOIN)
-- =============================================

SELECT
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID;
GO

-- =============================================
-- 4. SALES SUMMARY BY CUSTOMER (GROUP BY)
-- =============================================

SELECT
    c.FirstName,
    c.LastName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.FirstName,
    c.LastName;
GO

-- =============================================
-- 5. PRODUCTS ABOVE AVERAGE PRICE (SUBQUERY)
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
