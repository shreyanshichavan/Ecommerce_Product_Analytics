SELECT
    DATE_TRUNC('month', event_timestamp_utc) AS activity_month,
    COUNT(DISTINCT user_id) AS active_users
FROM ecommerce_events
GROUP BY 1
ORDER BY 1;

SELECT
    COUNT(*) AS repeat_buying_users
FROM (
    SELECT user_id
    FROM ecommerce_events
    WHERE event_type = 'purchase'
    GROUP BY user_id
    HAVING COUNT(DISTINCT order_id) > 1
) AS repeat_buyers;