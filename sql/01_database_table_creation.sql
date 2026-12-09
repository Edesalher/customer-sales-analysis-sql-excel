-- Creating a database

CREATE DATABASE Sample_Superstore;
GO

USE Sample_Superstore;
GO

-- Creating a raw data table for the data from the csv file to be loaded.

CREATE TABLE dbo.raw_data (
    [Row ID] NVARCHAR(255),
    [Order ID] NVARCHAR(255), 
    [Order Date] NVARCHAR(255),
    [Ship Date] NVARCHAR(255),
    [Ship Mode] NVARCHAR(255),
    [Customer ID] NVARCHAR(255),
    [Customer Name] NVARCHAR(255),
    [Segment] NVARCHAR(255),
    [Country] NVARCHAR(255),
    [City] NVARCHAR(255),
    [State] NVARCHAR(255),
    [Postal Code] NVARCHAR(255),
    [Region] NVARCHAR(255),
    [Product ID] NVARCHAR(255),
    [Category] NVARCHAR(255),
    [Sub-Category] NVARCHAR(255),
    [Product Name] NVARCHAR(255),
    [Sales] NVARCHAR(255),
    [Quantity] NVARCHAR(255),
    [Discount] NVARCHAR(255),
    [Profit] NVARCHAR(255)
);