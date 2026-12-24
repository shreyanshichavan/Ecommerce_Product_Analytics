SELECT
    product_name,
    category,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue_inr), 2) AS revenue,
    ROUND(SUM(profit_inr), 2) AS profit
FROM ecommerce_events
WHERE event_type = 'purchase'
GROUP BY product_name, category
ORDER BY revenue DESC
LIMIT 10;