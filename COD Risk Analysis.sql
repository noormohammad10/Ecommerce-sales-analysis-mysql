use ecommerce_fy2026;
SELECT 
    o.payment_mode,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT CASE WHEN o.order_status = 'Delivered' THEN o.order_id END) AS delivered_orders,
    COUNT(DISTINCT CASE WHEN o.order_status IN ('Returned', 'Cancelled') THEN o.order_id END) AS failed_orders,
    ROUND(
        COUNT(DISTINCT CASE WHEN o.order_status IN ('Returned', 'Cancelled') THEN o.order_id END) /
        COUNT(DISTINCT o.order_id) * 100, 2
    ) AS failure_rate_pct
FROM orders o
GROUP BY o.payment_mode
ORDER BY failure_rate_pct DESC;