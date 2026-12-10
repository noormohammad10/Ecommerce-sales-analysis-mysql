use ecommerce_fy2026;
SELECT 
    c.state,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,
    COUNT(DISTINCT CASE WHEN c.segment = 'Corporate' THEN o.order_id END) AS corporate_orders,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.state, c.city
ORDER BY net_revenue DESC;