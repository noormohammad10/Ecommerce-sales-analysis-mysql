use ecommerce_fy2026;
WITH order_totals AS (
    SELECT 
        o.order_id,
        SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
)
SELECT 
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_value), 2) AS total_delivered_revenue,
    ROUND(AVG(order_value), 2) AS average_order_value,
    ROUND(MAX(order_value), 2) AS highest_single_order_value
FROM order_totals;

-- Part B: Details of the Single Largest Order
SELECT 
    o.order_id,
    o.order_date,
    c.full_name AS customer_name,
    c.segment,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS largest_order_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY o.order_id, o.order_date, c.full_name, c.segment
ORDER BY largest_order_amount DESC
LIMIT 1;