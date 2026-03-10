-- Useful analytics queries for testing and demo

-- 1. Row counts
SELECT COUNT(*) AS staging_rows FROM dbo.stg_superstore;
SELECT COUNT(*) AS customer_rows FROM dbo.Customers;
SELECT COUNT(*) AS product_rows FROM dbo.Products;
SELECT COUNT(*) AS order_rows FROM dbo.Orders;
SELECT COUNT(*) AS orderitem_rows FROM dbo.OrderItems;
GO

-- 2. Test join
SELECT TOP 20
    o.OrderID,
    o.OrderDate,
    c.CustomerName,
    p.ProductName,
    oi.Quantity,
    oi.Sales,
    oi.Profit
FROM dbo.Orders o
JOIN dbo.Customers c
    ON o.CustomerID = c.CustomerID
JOIN dbo.OrderItems oi
    ON o.OrderID = oi.OrderID
JOIN dbo.Products p
    ON oi.ProductID = p.ProductID
ORDER BY o.OrderDate;
GO

-- 3. Total sales by region
SELECT
    c.Region,
    SUM(oi.Sales) AS TotalSales
FROM dbo.OrderItems oi
JOIN dbo.Orders o
    ON oi.OrderID = o.OrderID
JOIN dbo.Customers c
    ON o.CustomerID = c.CustomerID
GROUP BY c.Region
ORDER BY TotalSales DESC;
GO

-- 4. Monthly sales trend
SELECT
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    SUM(oi.Sales) AS TotalSales
FROM dbo.OrderItems oi
JOIN dbo.Orders o
    ON oi.OrderID = o.OrderID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
ORDER BY SalesYear, SalesMonth;
GO

-- 5. Profit by category
SELECT
    p.Category,
    SUM(oi.Profit) AS TotalProfit
FROM dbo.OrderItems oi
JOIN dbo.Products p
    ON oi.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY TotalProfit DESC;
GO

-- 6. Sales by customer segment
SELECT
    c.Segment,
    SUM(oi.Sales) AS TotalSales
FROM dbo.OrderItems oi
JOIN dbo.Orders o
    ON oi.OrderID = o.OrderID
JOIN dbo.Customers c
    ON o.CustomerID = c.CustomerID
GROUP BY c.Segment
ORDER BY TotalSales DESC;
GO