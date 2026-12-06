SELECT
r.rating_id,
    r.user_id,
    r.movie_id,
du.user_sk,
dm.movie_sk,
dd.date_id,
dt.time_id,
r.rating,
COUNT(*) OVER (PARTITION BY r.movie_id) AS movie_rating_count,
r.rating / 5 * 100 AS rating_percentage
FROM {{ ref('stg_ratings') }} AS r
JOIN {{ ref('dim_user') }} AS du
ON du.user_id = r.user_id
JOIN {{ ref('dim_movie') }} AS dm
ON dm.movie_id = r.movie_id
JOIN {{ ref('dim_date') }} AS dd
ON dd.date_id = TO_CHAR(r.rated_at, 'YYYYMMDD')::INTEGER
JOIN {{ ref('dim_time') }} AS dt
ON dt.rated_time = r.rated_at::TIME