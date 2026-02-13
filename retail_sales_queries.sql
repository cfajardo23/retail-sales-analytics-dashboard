-- Retail Sales Analytics - Analytical Queries

-- 1. Total Revenue by Category
-- Purpose: Identify which product categories drive the most revenue.
SELECT 
    c.CategoryName,
    SUM(si.Quantity * si.UnitPrice) as TotalRevenue
FROM SaleItems si
JOIN Products p ON si.ProductID = p.ProductID
JOIN Categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY TotalRevenue DESC;

-- 2. Top 5 Selling Products by Quantity
-- Purpose: Identify the most popular products.
SELECT 
    p.ProductName,
    SUM(si.Quantity) as TotalQuantitySold
FROM SaleItems si
JOIN Products p ON si.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalQuantitySold DESC
LIMIT 5;

-- 3. Daily Sales Trend (Last 30 Days)
-- Purpose: Monitor daily revenue performance.
SELECT 
    s.SaleDate,
    SUM(s.TotalAmount) as DailyRevenue,
    COUNT(s.SaleID) as TransactionCount
FROM Sales s
WHERE s.SaleDate >= date('now', '-30 days')
GROUP BY s.SaleDate
ORDER BY s.SaleDate;

-- 4. Low Stock Alert
-- Purpose: Identify products that need restocking (Stock < 20).
SELECT 
    p.ProductName,
    i.StockLevel,
    c.CategoryName
FROM Inventory i
JOIN Products p ON i.ProductID = p.ProductID
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE i.StockLevel < 20
ORDER BY i.StockLevel ASC;

-- 5. Customer Lifetime Value (Top 10)
-- Purpose: Identify highest spending customers.
SELECT 
    c.FirstName || ' ' || c.LastName as CustomerName,
    COUNT(s.SaleID) as PurchaseCount,
    SUM(s.TotalAmount) as TotalSpent
FROM Sales s
JOIN Customers c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerID
ORDER BY TotalSpent DESC
LIMIT 10;
