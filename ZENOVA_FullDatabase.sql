/* =========================================================
   ZENOVA | SQL SERVER DATABASE MANAGEMENT SYSTEM
   Database: NovaStoreDB
   Purpose : E-commerce database design, data management
             and reporting
   ========================================================= */

-- =========================================================
-- TASK 1: CREATE DATABASE
-- =========================================================
IF DB_ID(N'NovaStoreDB') IS NULL
BEGIN
    CREATE DATABASE NovaStoreDB;
    PRINT 'NovaStoreDB database created successfully.';
END
ELSE
BEGIN
    PRINT 'NovaStoreDB database already exists.';
END;
GO

USE NovaStoreDB;
GO

-- =========================================================
-- TASK 2: CREATE TABLES AND DEFINE RELATIONSHIPS
-- Tables are created only when they do not already exist.
-- =========================================================

-- 2.1 Categories
IF OBJECT_ID(N'dbo.Categories', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Categories (
        CategoryID INT IDENTITY(1,1) PRIMARY KEY,
        CategoryName NVARCHAR(100) NOT NULL UNIQUE,
        Description NVARCHAR(255),
        CreatedAt DATETIME2 DEFAULT GETDATE()
    );
END;
GO

-- 2.2 Products
IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products (
        ProductID INT IDENTITY(1,1) PRIMARY KEY,
        ProductName NVARCHAR(150) NOT NULL,
        CategoryID INT NOT NULL,
        Price DECIMAL(10,2) NOT NULL,
        Stock INT NOT NULL,
        Description NVARCHAR(255),
        CreatedAt DATETIME2 DEFAULT GETDATE(),
        CONSTRAINT FK_Products_Categories
            FOREIGN KEY (CategoryID) REFERENCES dbo.Categories(CategoryID)
    );
END;
GO

-- 2.3 Customers
IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customers (
        CustomerID INT IDENTITY(1,1) PRIMARY KEY,
        FirstName NVARCHAR(50) NOT NULL,
        LastName NVARCHAR(50) NOT NULL,
        Email NVARCHAR(100) NOT NULL UNIQUE,
        Phone NVARCHAR(20),
        City NVARCHAR(50),
        CreatedAt DATETIME2 DEFAULT GETDATE()
    );
END;
GO

-- 2.4 Orders
IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders (
        OrderID INT IDENTITY(1,1) PRIMARY KEY,
        CustomerID INT NOT NULL,
        OrderDate DATETIME2 DEFAULT GETDATE(),
        OrderStatus NVARCHAR(30) NOT NULL,
        TotalAmount DECIMAL(10,2) NOT NULL,
        CONSTRAINT FK_Orders_Customers
            FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID)
    );
END;
GO

-- 2.5 OrderDetails
IF OBJECT_ID(N'dbo.OrderDetails', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderDetails (
        OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
        OrderID INT NOT NULL,
        ProductID INT NOT NULL,
        Quantity INT NOT NULL CHECK (Quantity > 0),
        UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
        CONSTRAINT FK_OrderDetails_Orders
            FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),
        CONSTRAINT FK_OrderDetails_Products
            FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID)
    );
END;
GO

-- =========================================================
-- TASK 3: INSERT SAMPLE DATA
-- Explicit IDs preserve the existing sample data relationships.
-- NOT EXISTS checks prevent duplicate rows when rerun.
-- =========================================================

-- 3.1 Categories (5 records)
SET IDENTITY_INSERT dbo.Categories ON;
INSERT INTO dbo.Categories (CategoryID, CategoryName, Description)
SELECT v.CategoryID, v.CategoryName, v.Description
FROM (VALUES
    (1, N'Electronics', N'Electronic devices and accessories'),
    (2, N'Fashion', N'Clothing, shoes and accessories'),
    (3, N'Home & Living', N'Home furniture and decoration'),
    (4, N'Books', N'Books and educational materials'),
    (5, N'Sports', N'Sports equipment and outdoor products')
) AS v(CategoryID, CategoryName, Description)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Categories c WHERE c.CategoryID = v.CategoryID
);
SET IDENTITY_INSERT dbo.Categories OFF;
GO

-- 3.2 Products (11 records)
SET IDENTITY_INSERT dbo.Products ON;
INSERT INTO dbo.Products (ProductID, ProductName, CategoryID, Price, Stock, Description)
SELECT v.ProductID, v.ProductName, v.CategoryID, v.Price, v.Stock, v.Description
FROM (VALUES
    (1, N'Wireless Headphones', 1, 2499.90, 35, N'Bluetooth wireless headphones'),
    (2, N'Smart Watch', 1, 3299.90, 20, N'Smart watch with fitness tracking'),
    (3, N'Mechanical Keyboard', 1, 1899.90, 40, N'RGB mechanical keyboard'),
    (4, N'Classic T-Shirt', 2, 499.90, 60, N'Cotton basic t-shirt'),
    (5, N'Running Sneakers', 2, 2199.90, 25, N'Comfortable running shoes'),
    (6, N'Desk Lamp', 3, 799.90, 30, N'Modern LED desk lamp'),
    (7, N'Coffee Table', 3, 3499.90, 12, N'Minimalist wooden coffee table'),
    (8, N'Clean Code', 4, 899.90, 18, N'Programming book by Robert C. Martin'),
    (9, N'Atomic Habits', 4, 599.90, 22, N'Personal development book'),
    (10, N'Yoga Mat', 5, 649.90, 45, N'Non-slip exercise yoga mat'),
    (11, N'Dumbbell Set', 5, 1499.90, 15, N'Home workout dumbbell set')
) AS v(ProductID, ProductName, CategoryID, Price, Stock, Description)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Products p WHERE p.ProductID = v.ProductID
);
SET IDENTITY_INSERT dbo.Products OFF;
GO

-- 3.3 Customers (6 records)
SET IDENTITY_INSERT dbo.Customers ON;
INSERT INTO dbo.Customers (CustomerID, FirstName, LastName, Email, Phone, City)
SELECT v.CustomerID, v.FirstName, v.LastName, v.Email, v.Phone, v.City
FROM (VALUES
    (1, N'Deniz', N'Yılmaz', N'deniz.yilmaz@example.com', N'05321110001', N'Antalya'),
    (2, N'Ece', N'Kaya', N'ece.kaya@example.com', N'05321110002', N'İstanbul'),
    (3, N'Arda', N'Demir', N'arda.demir@example.com', N'05321110003', N'Ankara'),
    (4, N'Mina', N'Çelik', N'mina.celik@example.com', N'05321110004', N'İzmir'),
    (5, N'Ege', N'Şahin', N'ege.sahin@example.com', N'05321110005', N'Bursa'),
    (6, N'Duru', N'Aydın', N'duru.aydin@example.com', N'05321110006', N'Antalya')
) AS v(CustomerID, FirstName, LastName, Email, Phone, City)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Customers c WHERE c.CustomerID = v.CustomerID
);
SET IDENTITY_INSERT dbo.Customers OFF;
GO

-- 3.4 Orders (10 records)
SET IDENTITY_INSERT dbo.Orders ON;
INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate, OrderStatus, TotalAmount)
SELECT v.OrderID, v.CustomerID, v.OrderDate, v.OrderStatus, v.TotalAmount
FROM (VALUES
    (1, 1, CONVERT(DATETIME2, '2026-12-02T19:28:55.480'), N'Delivered', 2499.90),
    (2, 2, CONVERT(DATETIME2, '2026-12-02T19:28:55.480'), N'Shipped', 3799.80),
    (3, 3, CONVERT(DATETIME2, '2026-12-02T19:28:55.480'), N'Processing', 3299.90),
    (4, 4, CONVERT(DATETIME2, '2026-12-02T19:28:55.480'), N'Delivered', 1599.80),
    (5, 5, CONVERT(DATETIME2, '2026-12-02T19:28:55.480'), N'Pending', 2199.90),
    (6, 6, CONVERT(DATETIME2, '2026-12-02T19:28:55.480'), N'Shipped', 1499.90),
    (1006, 1, CONVERT(DATETIME2, '2026-12-03T10:30:00.000'), N'Delivered', 1899.90),
    (1007, 2, CONVERT(DATETIME2, '2026-12-03T14:15:00.000'), N'Shipped', 3499.90),
    (1008, 3, CONVERT(DATETIME2, '2026-12-04T11:00:00.000'), N'Processing', 899.90),
    (1009, 4, CONVERT(DATETIME2, '2026-12-05T09:45:00.000'), N'Pending', 649.90)
) AS v(OrderID, CustomerID, OrderDate, OrderStatus, TotalAmount)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Orders o WHERE o.OrderID = v.OrderID
);
SET IDENTITY_INSERT dbo.Orders OFF;
GO

-- 3.5 OrderDetails (11 records)
SET IDENTITY_INSERT dbo.OrderDetails ON;
INSERT INTO dbo.OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice)
SELECT v.OrderDetailID, v.OrderID, v.ProductID, v.Quantity, v.UnitPrice
FROM (VALUES
    (1, 1, 1, 1, 2499.90),
    (2, 2, 2, 1, 3299.90),
    (3, 2, 4, 1, 499.90),
    (4, 3, 2, 1, 3299.90),
    (5, 4, 6, 2, 799.90),
    (6, 5, 5, 1, 2199.90),
    (7, 6, 11, 1, 1499.90),
    (1003, 1006, 3, 1, 1899.90),
    (1004, 1007, 7, 1, 3499.90),
    (1005, 1008, 8, 1, 899.90),
    (1006, 1009, 10, 1, 649.90)
) AS v(OrderDetailID, OrderID, ProductID, Quantity, UnitPrice)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.OrderDetails od WHERE od.OrderDetailID = v.OrderDetailID
);
SET IDENTITY_INSERT dbo.OrderDetails OFF;
GO

-- =========================================================
-- TASK 4: SQL QUERIES
-- =========================================================

-- 4.1 Display all records from all tables
SELECT * FROM dbo.Categories;
SELECT * FROM dbo.Products;
SELECT * FROM dbo.Customers;
SELECT * FROM dbo.Orders;
SELECT * FROM dbo.OrderDetails;
GO

-- 4.2 List products with their category names (INNER JOIN)
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    p.Price,
    p.Stock
FROM dbo.Products AS p
INNER JOIN dbo.Categories AS c
    ON p.CategoryID = c.CategoryID;
GO

-- 4.3 List customers and their orders (INNER JOIN)
SELECT
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID;
GO

-- 4.4 Calculate order count and total spending by customer (GROUP BY)
SELECT
    c.FirstName,
    c.LastName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.FirstName,
    c.LastName;
GO

-- 4.5 List products priced above the average product price (SUBQUERY)
SELECT
    ProductID,
    ProductName,
    Price
FROM dbo.Products
WHERE Price > (
    SELECT AVG(Price)
    FROM dbo.Products
);
GO

-- =========================================================
-- TASK 5: CREATE AND DISPLAY VIEW
-- =========================================================

-- 5.1 Create or update the order summary view
CREATE OR ALTER VIEW dbo.vw_SiparisOzet
AS
SELECT
    o.OrderID,
    o.OrderDate,
    o.OrderStatus,
    c.FirstName + N' ' + c.LastName AS CustomerName,
    c.Email,
    o.TotalAmount
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON o.CustomerID = c.CustomerID;
GO

-- 5.2 Display the order summary view
SELECT * FROM dbo.vw_SiparisOzet;
GO

-- =========================================================
-- END OF ZENOVA DATABASE SCRIPT
-- =========================================================
