use ecommerce_fy2026;
SELECT 
    o.order_status,
    COUNT(DISTINCT o.order_id) AS affected_orders,
    SUM(oi.quantity) AS lost_units,
    ROUND(SUM(oi.quantity * p.selling_price), 2) AS gross_revenue_lost,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue_lost
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status IN ('Returned', 'Cancelled')
GROUP BY o.order_status;