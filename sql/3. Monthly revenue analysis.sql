-- Monthly NeT Reevenue

SELECT DATE_TRUNC('month', o.order_date)::DATE as "month",
SUM((oi.quantity*oi.unit_price) - oi.discount_amount) as monthly_revenue
FROM orders as o 
JOIN order_items as oi ON o.order_id = oi.order_id
WHERE status='completed'
GROUP BY 1
ORDER BY 1;

-- MoM Revenue Change

with cte_monthly_revenue as 
(SELECT DATE_TRUNC('month', o.order_date)::DATE as months,
SUM((oi.quantity*oi.unit_price) - oi.discount_amount) as monthly_revenue
FROM orders as o 
JOIN order_items as oi ON o.order_id = oi.order_id
WHERE status='completed'
GROUP BY 1),

cte_previous as 
(SELECT months,monthly_revenue,
LAG(monthly_revenue) OVER (ORDER BY months) as prv_revenue
FROM cte_monthly_revenue)

SELECT months,monthly_revenue,
prv_revenue, monthly_revenue-prv_revenue as net_change,
ROUND((monthly_revenue-prv_revenue)*100.0 / prv_revenue,2) as pct_change
FROM cte_previous;

-- 2024 vs 2025 Revenue
with cte_yearly_revenue as 
(SELECT DATE_TRUNC('year', o.order_date)::DATE as years,
SUM((oi.quantity*oi.unit_price) - oi.discount_amount) as yearly_revenue
FROM orders as o 
JOIN order_items as oi ON o.order_id = oi.order_id
WHERE status='completed'
GROUP BY 1),

cte_previous as 
(SELECT years,yearly_revenue,
LAG(yearly_revenue) OVER (ORDER BY years) as prv_revenue
FROM cte_yearly_revenue)

SELECT years,yearly_revenue,
prv_revenue, yearly_revenue-prv_revenue as net_change,
ROUND((yearly_revenue-prv_revenue)*100.0 / prv_revenue,2) as pct_change
FROM cte_previous;

-- Month to Month Comparison

WITH cte_monthly_compared as 
(SELECT EXTRACT(MONTH FROM order_date) AS month_num,
SUM(CASE WHEN EXTRACT(YEAR FROM order_date) = 2024 THEN ((oi.quantity*oi.unit_price) - oi.discount_amount) ELSE 0 END) AS sales_2024,
SUM(CASE WHEN EXTRACT(YEAR FROM order_date) = 2025 THEN ((oi.quantity*oi.unit_price) - oi.discount_amount) ELSE 0 END) AS sales_2025
FROM orders as o 
JOIN order_items as oi ON o.order_id = oi.order_id
WHERE status='completed'
GROUP BY 1 
ORDER BY 1),

cte_previous as 
(SELECT month_num,sales_2024,
LAG(sales_2024) OVER (ORDER BY month_num) as prv_2024_revenue,
sales_2025,
LAG(sales_2025) OVER (ORDER BY month_num) as prv_2025_revenue
FROM cte_monthly_compared)

SELECT month_num,sales_2024,
prv_2024_revenue, ROUND((sales_2024-prv_2024_revenue)*100.0 / prv_2024_revenue,2) as pct_2024_change,
sales_2025,
prv_2025_revenue, ROUND((sales_2025-prv_2025_revenue)*100.0 / prv_2025_revenue,2) as pct_2025_change
FROM cte_previous;



