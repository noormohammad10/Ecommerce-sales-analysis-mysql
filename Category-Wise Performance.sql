use ecommerce_fy2026;
WITH cat_summary AS (
    SELECT 
        p.category,
        COUNT(DISTINCT o.order_id) AS order_appearances,
        SUM(oi.quantity) AS total_units_sold,
        ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue,
        ROUND(SUM(oi.quantity * ((p.selling_price * (1 - oi.discount_pct / 100)) - p.cost_price)), 2) AS net_profit
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY p.category
)
SELECT 
    category,
    order_appearances,
    total_units_sold,
    net_revenue,
    net_profit,
    ROUND(net_revenue / SUM(net_revenue) OVER () * 100, 2) AS revenue_share_pct
FROM cat_summary
ORDER BY net_revenue DESC;