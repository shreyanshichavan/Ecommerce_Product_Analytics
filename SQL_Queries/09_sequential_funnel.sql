WITH views AS (
    SELECT
        session_id,
        product_id,
        MIN(event_timestamp_utc) AS view_time
    FROM ecommerce_events
    WHERE event_type = 'view'
    GROUP BY session_id, product_id
),
carts AS (
    SELECT
        v.session_id,
        v.product_id,
        MIN(e.event_timestamp_utc) AS cart_time
    FROM views v
    JOIN ecommerce_events e
      ON e.session_id = v.session_id
     AND e.product_id = v.product_id
    WHERE e.event_type = 'add_to_cart'
      AND e.event_timestamp_utc >= v.view_time
    GROUP BY v.session_id, v.product_id
),
purchases AS (
    SELECT DISTINCT c.session_id
    FROM carts c
    JOIN ecommerce_events e
      ON e.session_id = c.session_id
     AND e.product_id = c.product_id
    WHERE e.event_type = 'purchase'
      AND e.event_timestamp_utc >= c.cart_time
)
SELECT
    (SELECT COUNT(DISTINCT session_id) FROM views)
        AS view_sessions,
    (SELECT COUNT(DISTINCT session_id) FROM carts)
        AS cart_sessions,
    (SELECT COUNT(*) FROM purchases)
        AS purchase_sessions;