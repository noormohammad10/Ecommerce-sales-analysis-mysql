use ecommerce_fy2026;
SELECT 
    CASE 
        WHEN MONTH(o.order_date) BETWEEN 4 AND 6 THEN 'Q1 (Apr-Jun)'
        WHEN MONTH(o.order_date) BETWEEN 7 AND 9 THEN 'Q2 (Jul-Sep)'
        WHEN MONTH(o.order_date) BETWEEN 10 AND 12 THEN 'Q3 (Oct-Dec)'
        ELSE 'Q4 (Jan-Mar)'
    END AS fy_quarter,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS quarterly_revenue,
    ROUND(SUM(oi.quantity * ((p.selling_price * (1 - oi.discount_pct / 100)) - p.cost_price)), 2) AS quarterly_profit
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY fy_quarter
ORDER BY quarterly_revenue DESC;