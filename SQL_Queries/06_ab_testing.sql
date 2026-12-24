WITH user_results AS (
    SELECT
        experiment_group,
        user_id,
        BOOL_OR(event_type = 'purchase') AS bought
    FROM ecommerce_events
    GROUP BY experiment_group, user_id
)
SELECT
    experiment_group,
    COUNT(*) AS users,
    COUNT(*) FILTER (WHERE bought) AS buyers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE bought) /
        NULLIF(COUNT(*), 0), 2
    ) AS conversion_pct
FROM user_results
GROUP BY experiment_group
ORDER BY experiment_group;