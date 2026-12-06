SELECT
    m.movie_id,
    m.title AS movie_title,
    COUNT(r.rating_id) AS rating_count,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM {{ ref('stg_movies') }} AS m
LEFT JOIN {{ ref('stg_ratings') }} AS r
    ON r.movie_id = m.movie_id
GROUP BY
    m.movie_id,
    m.title
ORDER BY
    rating_count DESC,
    average_rating DESC,
    movie_title,
    m.movie_id
LIMIT 10