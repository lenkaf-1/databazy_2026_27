SELECT
    COALESCE(a.age_group_name, 'unknown') AS age_group,
    COUNT(r.rating_id) AS rating_count,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM {{ ref('stg_ratings') }} AS r
JOIN {{ ref('stg_users') }} AS u
    ON u.user_id = r.user_id
LEFT JOIN {{ ref('stg_age_groups') }} AS a
    ON a.age_group_id = u.age
GROUP BY
    COALESCE(a.age_group_name, 'unknown')
