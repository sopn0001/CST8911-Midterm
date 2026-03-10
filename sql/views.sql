-- Clean views for Power BI

IF OBJECT_ID('dbo.vw_sales_by_region', 'V') IS NOT NULL
    DROP VIEW dbo.vw_sales_by_region;
GO

IF OBJECT_ID('dbo.vw_monthly_sales', 'V') IS NOT NULL
    DROP VIEW dbo.vw_monthly_sales;
GO

IF OBJECT_ID('dbo.vw_profit_by_category', 'V') IS NOT NULL
    DROP VIEW dbo.vw_profit_by_category;
GO

IF OBJECT_ID('dbo.vw_sales_by_segment', 'V') IS NOT NULL
    DROP VIEW dbo.vw_sales_by_segment;
GO

CREATE VIEW dbo.vw_sales_by_region AS
SELECT
    c.Region,
    SUM(oi.Sales) AS TotalSales
FROM dbo.OrderItems oi
JOIN dbo.Orders o
    ON oi.OrderID = o.OrderID
JOIN dbo.Customers c
    ON o.CustomerID = c.CustomerID
GROUP BY c.Region;
GO

CREATE VIEW dbo.vw_monthly_sales AS
SELECT
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    SUM(oi.Sales) AS TotalSales
FROM dbo.OrderItems oi
JOIN dbo.Orders o
    ON oi.OrderID = o.OrderID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate);
GO

CREATE VIEW dbo.vw_profit_by_category AS
SELECT
    p.Category,
    SUM(oi.Profit) AS TotalProfit
FROM dbo.OrderItems oi
JOIN dbo.Products p
    ON oi.ProductID = p.ProductID
GROUP BY p.Category;
GO

CREATE VIEW dbo.vw_sales_by_segment AS
SELECT
    c.Segment,
    SUM(oi.Sales) AS TotalSales
FROM dbo.OrderItems oi
JOIN dbo.Orders o
    ON oi.OrderID = o.OrderID
JOIN dbo.Customers c
    ON o.CustomerID = c.CustomerID
GROUP BY c.Segment;
GO