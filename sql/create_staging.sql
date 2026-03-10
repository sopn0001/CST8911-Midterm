-- Raw landing table for Superstore CSV

IF OBJECT_ID('dbo.stg_superstore', 'U') IS NOT NULL
    DROP TABLE dbo.stg_superstore;
GO

CREATE TABLE dbo.stg_superstore (
    RowID INT,
    OrderID VARCHAR(50),
    OrderDate DATE,
    ShipDate DATE,
    ShipMode VARCHAR(50),
    CustomerID VARCHAR(50),
    CustomerName VARCHAR(150),
    Segment VARCHAR(50),
    Country VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    PostalCode VARCHAR(20),
    Region VARCHAR(50),
    ProductID VARCHAR(50),
    Category VARCHAR(100),
    SubCategory VARCHAR(100),
    ProductName VARCHAR(255),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(6,2),
    Profit DECIMAL(12,4)
);
GO