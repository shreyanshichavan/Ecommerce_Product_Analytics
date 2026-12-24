SELECT
    ROUND(SUM(revenue_inr), 2) AS total_revenue,
    ROUND(SUM(profit_inr), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(
        100.0 * SUM(profit_inr) /
        NULLIF(SUM(revenue_inr), 0), 2
    ) AS profit_margin_pct
FROM ecommerce_events
WHERE event_type = 'purchase';

SELECT COUNT(DISTINCT user_id) AS total_users
FROM ecommerce_events;