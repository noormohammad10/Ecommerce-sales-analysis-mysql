use ecommerce_fy2026;
WITH product_rev AS (
    SELECT 
        p.product_name,
        p.category,
        ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT 
    product_name,
    category,
    net_revenue,
    ROUND(net_revenue / SUM(net_revenue) OVER () * 100, 2) AS revenue_share_pct,
    ROUND(SUM(net_revenue) OVER (ORDER BY net_revenue DESC) / SUM(net_revenue) OVER () * 100, 2) AS cumulative_revenue_pct
FROM product_rev
ORDER BY net_revenue DESC;