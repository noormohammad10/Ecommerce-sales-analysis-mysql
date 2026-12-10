use ecommerce_fy2026;
WITH cohort_sales AS (
    SELECT 
        CASE 
            WHEN c.signup_date >= '2025-04-01' THEN 'New Customers (FY 2026)'
            ELSE 'Existing Customers (Pre-FY 2026)'
        END AS customer_cohort,
        COUNT(DISTINCT c.customer_id) AS active_buyers,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS net_revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY customer_cohort
)
SELECT 
    customer_cohort,
    active_buyers,
    total_orders,
    net_revenue,
    ROUND(net_revenue / SUM(net_revenue) OVER () * 100, 2) AS revenue_share_pct
FROM cohort_sales;