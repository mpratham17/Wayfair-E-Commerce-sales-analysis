-- Revenue by product category.

SELECT category,
SUM((quantity*unit_price)-discount_amount) as revenue
FROM products as p 
JOIN order_items as oi ON oi.product_id = p.product_id
JOIN orders as o ON oi.order_id = o.order_id
WHERE status='completed'
GROUP BY 1
ORDER BY 2 DESC;

-- 10 the best-selling products.

SELECT product_name,
SUM(quantity) as quantity_sold,
SUM((quantity*unit_price)-discount_amount) as revenue
FROM products as p 
JOIN order_items as oi ON oi.product_id = p.product_id
JOIN orders as o ON oi.order_id = o.order_id
WHERE status='completed'
GROUP BY 1
ORDER BY 3 DESC,2 DESC
LIMIT 10;

-- category mix throughout the year.

WITH cte_monthly_category_revenue as 
(SELECT DATE_TRUNC('month', o.order_date)::DATE as months,
p.category,
SUM((oi.quantity*oi.unit_price) - oi.discount_amount) as category_revenue
FROM products as p 
JOIN order_items as oi ON oi.product_id = p.product_id
JOIN orders as o ON oi.order_id = o.order_id
WHERE status='completed'
GROUP BY 1,2),

cte_monthly as (
SELECT months,category,category_revenue,
SUM(category_revenue) OVER (PARTITION BY months) as monthly_revenue
FROM cte_monthly_category_revenue
)

SELECT months,category,category_revenue,
ROUND((category_revenue) * 100.0 / monthly_revenue,2) as Category_contribution
FROM cte_monthly
ORDER BY 1,4 DESC;    