USE Sample_Superstore
GO

-- Verifying whether the sales column represents the total sales amount of each order.

SELECT 
    product_id,
    product_name,
    sales,
    quantity,
    discount,
    (sales / (1 - discount)) / quantity AS unit_price -- price must be equal
FROM dbo.orders
WHERE
    category = 'Furniture' 
    AND subcategory = 'Chairs' 
    AND product_id = 'FUR-CH-10004063';


-- Total orders per year

SELECT 
    YEAR(order_date) AS order_year,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.orders 
GROUP BY YEAR(order_date);


-- Checking the date range for orders during the last year (2017)
-- 2017 will be the year to analyze.

SELECT
    MIN(order_date) AS min_date,
    MAX(order_date) AS max_date
FROM dbo.orders 
WHERE YEAR(order_date) = 2017;