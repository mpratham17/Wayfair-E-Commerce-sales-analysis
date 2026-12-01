-- PROJECT: E-commerce Analytics
-- SECTION: Sales Performance Analysis
-- =========================================

-- Which months experienced a decline in revenue?

WITH monthly as (SELECT 
DATE_TRUNC('month', o.order_date) AS month_start,
TO_CHAR(order_date, 'MM-YYYY') as "month",
SUM(oi.quantity*oi.unit_price) as revenue

FROM orders as o
JOIN order_items as oi ON o.order_id = oi.order_id
WHERE status='completed'
GROUP BY 1,2)
,

cte_previous as (
SELECT month,revenue,
LAG(revenue) OVER (ORDER BY month_start) as previous_month_revenue
FROM monthly
)

SELECT TO_DATE(month, 'MM/YYYY'), revenue, previous_month_revenue,
ROUND((previous_month_revenue-revenue)/previous_month_revenue * 100,2) as revenue_change
FROM cte_previous
WHERE previous_month_revenue>revenue;

-- =======================================

-- Is the business experiencing consistent month-over-month revenue growth?
WITH monthly as (SELECT 
DATE_TRUNC('month', o.order_date) AS month_start,
TO_CHAR(order_date, 'MM-YYYY') as "month",
SUM(oi.quantity*oi.unit_price) as revenue

FROM orders as o
JOIN order_items as oi ON o.order_id = oi.order_id
WHERE status='completed'
GROUP BY 1,2),

cte_previous as (
SELECT month,revenue,
LAG(revenue) OVER (ORDER BY month_start) as previous_month_revenue
FROM monthly
)

SELECT TO_DATE(month, 'MM/YYYY'), revenue, previous_month_revenue,
ROUND((revenue-previous_month_revenue)/previous_month_revenue * 100,2) as revenue_change
FROM cte_previous;

-- =======================================

-- What percentage of orders are cancelled, and which states or payment methods have the highest cancellation rates?

SELECT payment_method,
ROUND(COUNT(CASE WHEN status<>'completed' THEN 1 END) * 100.0 / COUNT(*),2)  as cancled_pct
FROM orders 
GROUP BY 1;

SELECT state,
ROUND(COUNT(CASE WHEN status<>'completed' THEN 1 END) * 100.0 / COUNT(*),2)  as cancled_pct
FROM orders as o
JOIN customers as c ON o.customer_id = c.customer_id
GROUP BY 1;


