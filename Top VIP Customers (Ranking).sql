use ecommerce_fy2026;
WITH customer_spend AS (
    SELECT 
        c.segment,
        c.full_name,
        c.city,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)), 2) AS total_spend,
        DENSE_RANK() OVER (
            PARTITION BY c.segment 
            ORDER BY SUM(oi.quantity * p.selling_price * (1 - oi.discount_pct / 100)) DESC
        ) AS rank_in_segment
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.segment, c.customer_id, c.full_name, c.city
)
SELECT 
    segment,
    rank_in_segment,
    full_name,
    city,
    total_orders,
    total_spend
FROM customer_spend
WHERE rank_in_segment <= 2
ORDER BY segment, rank_in_segment;