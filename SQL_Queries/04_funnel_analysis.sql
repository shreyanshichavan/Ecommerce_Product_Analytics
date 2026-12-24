WITH session_funnel AS (
    SELECT
        session_id,
        BOOL_OR(event_type = 'view') AS viewed,
        BOOL_OR(event_type = 'add_to_cart') AS carted,
        BOOL_OR(event_type = 'purchase') AS purchased
    FROM ecommerce_events
    GROUP BY session_id
)
SELECT
    COUNT(*) AS total_sessions,
    COUNT(*) FILTER (WHERE viewed) AS view_sessions,
    COUNT(*) FILTER (WHERE carted) AS cart_sessions,
    COUNT(*) FILTER (WHERE purchased) AS purchase_sessions,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE purchased) /
        NULLIF(COUNT(*), 0), 2
    ) AS session_conversion_pct
FROM session_funnel;