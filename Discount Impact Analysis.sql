use ecommerce_fy2026;
SELECT 
    oi.discount_pct,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_units_ordered,
    ROUND(SUM(oi.quantity * p.selling_price * (oi.discount_pct / 100)), 2) AS total_discount_amount_given,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue_generated
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY oi.discount_pct
ORDER BY oi.discount_pct DESC;