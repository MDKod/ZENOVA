
USE NovaStoreDB;
GO

-- =============================================
-- 1. CATEGORIES
-- =============================================

INSERT INTO Categories (CategoryName, Description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Fashion', 'Clothing, shoes and accessories'),
('Home & Living', 'Home furniture and decoration'),
('Books', 'Books and educational materials'),
('Sports', 'Sports equipment and outdoor products');
GO

-- =============================================
-- 2. PRODUCTS
-- =============================================

INSERT INTO Products
(ProductName, CategoryID, Price, Stock, Description)
VALUES
('Wireless Headphones', 1, 2499.90, 35, 'Bluetooth wireless headphones'),
('Smart Watch', 1, 3299.90, 20, 'Smart watch with fitness tracking'),
('Mechanical Keyboard', 1, 1899.90, 40, 'RGB mechanical keyboard'),
('Classic T-Shirt', 2, 499.90, 60, 'Cotton basic t-shirt'),
('Running Sneakers', 2, 2199.90, 25, 'Comfortable running shoes'),
('Desk Lamp', 3, 799.90, 30, 'Modern LED desk lamp'),
('Coffee Table', 3, 3499.90, 12, 'Minimalist wooden coffee table'),
('Clean Code', 4, 899.90, 18, 'Programming book by Robert C. Martin'),
('Atomic Habits', 4, 599.90, 22, 'Personal development book'),
('Yoga Mat', 5, 649.90, 45, 'Non-slip exercise yoga mat'),
('Dumbbell Set', 5, 1499.90, 15, 'Home workout dumbbell set');
GO
