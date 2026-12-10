use ecommerce_fy2026;
WITH order_values AS (
    SELECT 
        o.order_id,
        o.payment_mode,
        SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)) AS order_amount
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id, o.payment_mode
)
SELECT 
    payment_mode,
    COUNT(order_id) AS delivered_orders,
    ROUND(SUM(order_amount), 2) AS total_revenue,
    ROUND(AVG(order_amount), 2) AS avg_order_value,
    ROUND(MAX(order_amount), 2) AS max_single_transaction
FROM order_values
GROUP BY payment_mode
ORDER BY avg_order_value DESC;