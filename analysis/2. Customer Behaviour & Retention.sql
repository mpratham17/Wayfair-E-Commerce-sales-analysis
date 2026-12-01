-- PROJECT: E-commerce Analytics
-- SECTION: Customer Behaviour & Retention
-- =========================================

-- Which acquisition channels bring in the most customers, and which channels generate the highest revenue?

SELECT acquisition_channel, COUNT(*) as total_customers
FROM customers 
GROUP BY 1
ORDER BY 2 DESC;

SELECT acquisition_channel,
SUM(quantity*unit_price) as revenue,
COUNT(*) as total_customers,
ROUND(SUM((quantity*unit_price))/COUNT(*),2) as revenue_per_customer
FROM customers as c
JOIN orders as o ON c.customer_id = o.customer_id
JOIN order_items as oi ON oi.order_id = o.order_id
WHERE status='completed'
GROUP BY 1
ORDER BY 4 DESC;