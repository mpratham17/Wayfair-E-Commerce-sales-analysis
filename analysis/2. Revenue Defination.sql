SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS month,
    SUM(
        (oi.quantity * oi.unit_price) - oi.discount_amount
    ) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY 1
ORDER BY 1;