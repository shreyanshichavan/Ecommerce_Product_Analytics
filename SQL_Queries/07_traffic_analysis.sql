SELECT
    traffic_source,
    COUNT(DISTINCT session_id) AS sessions,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(revenue_inr), 2) AS revenue
FROM ecommerce_events
GROUP BY traffic_source
ORDER BY revenue DESC;