WITH user_months AS (
    SELECT DISTINCT
        user_id,
        DATE_TRUNC('month', event_date)::date AS activity_month
    FROM ecommerce_events
),
cohorts AS (
    SELECT
        user_id,
        MIN(activity_month) AS cohort_month
    FROM user_months
    GROUP BY user_id
),
cohort_activity AS (
    SELECT
        c.cohort_month,
        u.user_id,
        (
            (EXTRACT(YEAR FROM u.activity_month)
             - EXTRACT(YEAR FROM c.cohort_month)) * 12
            + EXTRACT(MONTH FROM u.activity_month)
            - EXTRACT(MONTH FROM c.cohort_month)
        )::int AS month_number
    FROM user_months u
    JOIN cohorts c ON u.user_id = c.user_id
)
SELECT
    cohort_month,
    month_number,
    COUNT(DISTINCT user_id) AS active_users,
    ROUND(
        100.0 * COUNT(DISTINCT user_id)
        / NULLIF(
            MAX(COUNT(DISTINCT user_id))
            OVER (PARTITION BY cohort_month), 0
        ), 2
    ) AS retention_pct
FROM cohort_activity
GROUP BY cohort_month, month_number
ORDER BY cohort_month, month_number;