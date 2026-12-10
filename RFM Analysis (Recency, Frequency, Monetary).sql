use ecommerce_fy2026;
SELECT 
    c.customer_id,
    c.full_name,
    c.segment,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF('2026-03-31', MAX(o.order_date)) AS recency_days,
    COUNT(DISTINCT o.order_id) AS frequency_orders,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS monetary_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.full_name, c.segment
ORDER BY monetary_value DESC;