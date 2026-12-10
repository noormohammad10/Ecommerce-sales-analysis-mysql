use ecommerce_fy2026;
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    COALESCE(SUM(CASE WHEN o.order_status = 'Delivered' THEN oi.quantity ELSE 0 END), 0) AS delivered_units,
    COALESCE(ROUND(SUM(CASE WHEN o.order_status = 'Delivered' THEN oi.quantity * p.selling_price * (1 - oi.discount_pct / 100) ELSE 0 END), 2), 0) AS net_revenue,
    COALESCE(ROUND(SUM(CASE WHEN o.order_status = 'Delivered' THEN oi.quantity * ((p.selling_price * (1 - oi.discount_pct / 100)) - p.cost_price) ELSE 0 END), 2), 0) AS net_profit
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY delivered_units ASC, net_revenue ASC
LIMIT 3;