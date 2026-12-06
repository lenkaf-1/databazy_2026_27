SELECT
    DATE_TRUNC('month', rated_at)::DATE AS rating_month,
    COUNT(rating_id) AS rating_count,
    ROUND(AVG(rating), 2) AS average_rating
FROM {{ ref('stg_ratings') }}
GROUP BY
    DATE_TRUNC('month', rated_at)::DATE
ORDER BY
    rating_month