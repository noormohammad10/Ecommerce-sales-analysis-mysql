use ecommerce_fy2026;
WITH seasonal_comparison AS (
    SELECT 
        CASE 
            WHEN o.order_date BETWEEN '2025-10-01' AND '2025-11-30' THEN 'Peak Festive (Oct-Nov 2025)'
            ELSE 'Non-Festive (Rest of FY26)'
        END AS period_type,
        CASE 
            WHEN o.order_date BETWEEN '2025-10-01' AND '2025-11-30' THEN 61
            ELSE 304
        END AS days_in_period,
        COUNT(DISTINCT o.order_id) AS delivered_orders,
        ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS total_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY period_type, days_in_period
),
daily_rates AS (
    SELECT 
        period_type,
        days_in_period,
        delivered_orders,
        total_revenue,
        ROUND(total_revenue / days_in_period, 2) AS avg_daily_revenue
    FROM seasonal_comparison
)
SELECT 
    period_type,
    days_in_period,
    delivered_orders,
    total_revenue,
    avg_daily_revenue,
    ROUND(
        (avg_daily_revenue - MIN(avg_daily_revenue) OVER ()) / 
        MIN(avg_daily_revenue) OVER () * 100, 2
    ) AS daily_sales_lift_pct
FROM daily_rates
ORDER BY avg_daily_revenue DESC;