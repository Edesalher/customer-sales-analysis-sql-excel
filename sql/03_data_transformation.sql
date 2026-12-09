USE Sample_Superstore
GO

-- Data transformation: Modifying column names and changing data types when necessary.

SELECT
    TRY_CAST([Row ID] AS INT) AS row_id,
    [Order ID] AS order_id,
    TRY_CONVERT(DATE, [Order Date], 101) AS order_date,
    TRY_CONVERT(DATE, [Ship Date], 101) AS ship_date,
    [Ship Mode] AS ship_mode,
    [Customer ID] AS customer_id,
    [Customer Name] AS customer_name,
    [Segment] AS segment,
    [Country] AS country,
    [City] AS city,
    [State] AS state,
    [Postal Code] AS postal_code,
    [Region] AS region,
    [Product ID] AS product_id,
    [Category] AS category,
    [Sub-Category] AS subcategory,
    [Product Name] AS product_name,
    TRY_CAST(sales AS DECIMAL(12,4)) AS sales,
    TRY_CAST(quantity AS INT) AS quantity,
    TRY_CAST(discount AS DECIMAL(5,2)) AS discount,
    TRY_CAST(profit AS DECIMAL(12,4)) AS profit
INTO dbo.orders
FROM dbo.raw_data;

SELECT * FROM orders;
