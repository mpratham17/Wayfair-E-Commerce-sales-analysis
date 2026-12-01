-- Return and Cancellation rates by category.
SELECT category,
ROUND((COUNT(DISTINCT CASE WHEN status='returned' THEN oi.order_id END)*100.0)/COUNT(DISTINCT oi.order_id) ,2) as returend_percentage,
ROUND((COUNT(DISTINCT CASE WHEN status='canceled' THEN oi.order_id END)*100.0)/COUNT(DISTINCT oi.order_id) ,2) as cancelled_percentage
FROM products as p 
JOIN order_items as oi ON oi.product_id = p.product_id
JOIN orders as o ON oi.order_id = o.order_id
GROUP BY 1;

-- Average order value (AOV) by category
SELECT category,
ROUND(SUM((oi.quantity*oi.unit_price) - oi.discount_amount)/COUNT(DISTINCT oi.order_id),2)
FROM products as p 
JOIN order_items as oi ON oi.product_id = p.product_id
JOIN orders as o ON oi.order_id = o.order_id
WHERE o.status='completed'
GROUP BY 1
ORDER BY 2 DESC;