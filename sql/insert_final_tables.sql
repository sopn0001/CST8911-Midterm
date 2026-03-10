-- Load data from staging into final normalized tables

-- Clear child tables first, then parent tables
DELETE FROM dbo.OrderItems;
DELETE FROM dbo.Orders;
DELETE FROM dbo.Products;
DELETE FROM dbo.Customers;
GO

-- Customers: one row per CustomerID
INSERT INTO dbo.Customers (
    CustomerID,
    CustomerName,
    Segment,
    Country,
    City,
    State,
    PostalCode,
    Region
)
SELECT
    CustomerID,
    MIN(CustomerName) AS CustomerName,
    MIN(Segment) AS Segment,
    MIN(Country) AS Country,
    MIN(City) AS City,
    MIN(State) AS State,
    MIN(PostalCode) AS PostalCode,
    MIN(Region) AS Region
FROM dbo.stg_superstore
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID;
GO

-- Products: one row per ProductID
INSERT INTO dbo.Products (
    ProductID,
    Category,
    SubCategory,
    ProductName
)
SELECT
    ProductID,
    MIN(Category) AS Category,
    MIN(SubCategory) AS SubCategory,
    MIN(ProductName) AS ProductName
FROM dbo.stg_superstore
WHERE ProductID IS NOT NULL
GROUP BY ProductID;
GO

-- Orders: one row per OrderID
INSERT INTO dbo.Orders (
    OrderID,
    OrderDate,
    ShipDate,
    ShipMode,
    CustomerID
)
SELECT
    OrderID,
    MIN(OrderDate) AS OrderDate,
    MIN(ShipDate) AS ShipDate,
    MIN(ShipMode) AS ShipMode,
    MIN(CustomerID) AS CustomerID
FROM dbo.stg_superstore
WHERE OrderID IS NOT NULL
  AND CustomerID IS NOT NULL
GROUP BY OrderID;
GO

-- OrderItems: keep all order lines
INSERT INTO dbo.OrderItems (
    OrderID,
    ProductID,
    Sales,
    Quantity,
    Discount,
    Profit
)
SELECT
    OrderID,
    ProductID,
    Sales,
    Quantity,
    Discount,
    Profit
FROM dbo.stg_superstore
WHERE OrderID IS NOT NULL
  AND ProductID IS NOT NULL;
GO