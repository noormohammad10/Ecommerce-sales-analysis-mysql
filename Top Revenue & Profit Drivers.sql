use ecommerce_fy2026;
SELECT 
    p.product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue,
    ROUND(SUM(oi.quantity * ((p.selling_price * (1 - oi.discount_pct / 100)) - p.cost_price)), 2) AS net_profit
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY net_revenue DESC
LIMIT 3;

-- Part B: Products Ranked by Net Profit Margin %
SELECT 
    p.product_name,
    p.category,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue,
    ROUND(SUM(oi.quantity * ((p.selling_price * (1 - oi.discount_pct / 100)) - p.cost_price)), 2) AS net_profit,
    ROUND(
        SUM(oi.quantity * ((p.selling_price * (1 - oi.discount_pct / 100)) - p.cost_price)) /
        SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)) * 100, 2
    ) AS net_profit_margin_pct
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY net_profit_margin_pct DESC;