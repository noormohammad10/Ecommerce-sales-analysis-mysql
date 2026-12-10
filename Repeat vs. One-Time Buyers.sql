use ecommerce_fy2026;
WITH customer_orders AS (
    SELECT 
        c.customer_id,
        c.full_name,
        COUNT(DISTINCT o.order_id) AS delivered_order_count,
        ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS customer_revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.full_name
)
SELECT 
    CASE 
        WHEN delivered_order_count > 1 THEN 'Repeat Buyer (2+ Orders)'
        ELSE 'One-Time Buyer (1 Order)'
    END AS buyer_type,
    COUNT(customer_id) AS customer_count,
    ROUND(COUNT(customer_id) / SUM(COUNT(customer_id)) OVER () * 100, 2) AS customer_pct,
    ROUND(SUM(customer_revenue), 2) AS total_revenue,
    ROUND(SUM(customer_revenue) / SUM(SUM(customer_revenue)) OVER () * 100, 2) AS revenue_share_pct
FROM customer_orders
GROUP BY buyer_type;