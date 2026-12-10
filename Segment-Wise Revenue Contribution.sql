use ecommerce_fy2026;
WITH segment_rev AS (
    SELECT 
        c.segment,
        COUNT(DISTINCT c.customer_id) AS active_customers,
        COUNT(DISTINCT o.order_id) AS delivered_orders,
        SUM(oi.quantity) AS total_units,
        ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.segment
)
SELECT 
    segment,
    active_customers,
    delivered_orders,
    total_units,
    net_revenue,
    ROUND(net_revenue / SUM(net_revenue) OVER () * 100, 2) AS revenue_share_pct,
    ROUND(net_revenue / delivered_orders, 2) AS segment_aov
FROM segment_rev
ORDER BY net_revenue DESC;