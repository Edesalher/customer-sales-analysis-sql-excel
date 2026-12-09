USE Sample_Superstore
GO

-- Total sales, total customers and purchase per customer during the last year (2017)

WITH total_sales_per_order AS (
    SELECT 
        order_id,
        order_date,
        customer_id,
        SUM(sales) AS total_sales
    FROM dbo.orders
    GROUP BY order_id, order_date, customer_id
)
SELECT 
    COUNT(DISTINCT customer_id) AS total_customer,
    ROUND(SUM(total_sales), 2) AS total_sales,
    ROUND(SUM(total_sales) / COUNT(DISTINCT customer_id), 2) AS revenue_per_customer
FROM total_sales_per_order
WHERE YEAR(order_date) = 2017;


-- Proportion of recurring and non-recurring customers during the last year

WITH customers_total_orders AS (
    SELECT
        customer_id,
        customer_name,
        COUNT(DISTINCT order_id) AS total_orders
    FROM dbo.orders
    WHERE YEAR(order_date) = 2017
    GROUP BY customer_id, customer_name
)
SELECT
    COUNT(customer_id) AS total_customers,
    ROUND(
        COUNT(CASE WHEN total_orders > 1 THEN 1 END) * 100.0 / COUNT(customer_id)
        , 2
    ) AS proportion_recurring_customers,
    ROUND(
        COUNT(CASE WHEN total_orders = 1 THEN 1 END) * 100.0 / COUNT(customer_id)
        , 2
    ) AS proportion_non_recurring_customers
FROM customers_total_orders;


-- Contribution of recurring customers to total sales during the last year.

WITH customer_total_purchases AS (
    SELECT
        customer_id,
        SUM(sales) AS total_purchases
    FROM dbo.orders
    WHERE YEAR(order_date) = 2017
    GROUP BY customer_id
),
customer_contribution AS (
    SELECT
        customer_id,
        total_purchases,
        total_purchases * 100.0 / SUM(total_purchases) OVER() AS contribution_to_total
    FROM customer_total_purchases
)
SELECT
    ROUND(SUM(contribution_to_total), 2) AS contibution_recurring_customers,
    100 - ROUND(SUM(contribution_to_total), 2) AS contibution_non_recurring_customers
FROM customer_contribution
WHERE customer_id IN (
    SELECT
        customer_id
    FROM dbo.orders
    WHERE YEAR(order_date) = 2017
    GROUP BY customer_id
    HAVING COUNT(DISTINCT order_id) > 1
);


-- Contribution from the top 20% of customers who spent the most during the last year.
-- For this calculation I've rounded up the 20% of top customers to the nearest whole number.

WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(sales) AS total_spent
    FROM dbo.orders
    WHERE YEAR(order_date) = 2017
    GROUP BY customer_id
),
all_customer_contribution AS (
    SELECT
        customer_id,
        total_spent,
        total_spent * 100.0 / SUM(total_spent) OVER() AS contribution_to_total
    FROM customer_spending
),
top_customers AS (
    SELECT
        TOP 139 --20% of 693 customers = 138.6 ~ 139
        *
    FROM all_customer_contribution
    ORDER BY total_spent DESC
)
SELECT 
    ROUND(SUM(contribution_to_total), 2) AS contribution_top_20_percentage,
    100 - ROUND(SUM(contribution_to_total), 2) AS Remaining
FROM top_customers;


-- Total revenue by customer segment and its contribution during the last year.

WITH customer_total_purchases AS (
    SELECT
        customer_id,
        segment,
        SUM(sales) AS total_purchases
    FROM dbo.orders
    WHERE YEAR(order_date) = 2017
    GROUP BY customer_id, segment
),
revenue_by_segment AS (
    SELECT 
        segment,
        COUNT(*) AS customer_count,
        SUM(total_purchases) AS total_revenue
    FROM customer_total_purchases
    GROUP BY segment
)
SELECT
    segment,
    customer_count,
    total_revenue,
    ROUND(total_revenue * 100.0 / SUM(total_revenue) OVER(), 2) AS contribution
FROM revenue_by_segment
ORDER BY total_revenue DESC;


-- Checkin how many recurring customers belong to the segment with the highest revenue (Customer).

WITH consumer_customers AS (
    SELECT DISTINCT
        customer_id
    FROM dbo.orders
    WHERE YEAR(order_date) = 2017 AND segment = 'Consumer'
),
recurring_consumer_customers AS (
    SELECT
        customer_id
    FROM dbo.orders
    WHERE YEAR(order_date) = 2017 AND segment = 'Consumer'
    GROUP BY customer_id
    HAVING COUNT(DISTINCT order_id) > 1
)
SELECT
    COUNT(*) AS total_consumer_customers,
    COUNT(r.customer_id) AS recurring_consumer_customers,
    ROUND(COUNT(r.customer_id) * 100.0 / COUNT(*), 2) AS percentage_recurring
FROM consumer_customers c
LEFT JOIN recurring_consumer_customers r
    ON r.customer_id = c.customer_id;
