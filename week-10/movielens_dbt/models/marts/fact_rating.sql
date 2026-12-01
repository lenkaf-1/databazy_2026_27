SELECT r.rating_id, du.user_sk, dm.movie_sk, 
        TO_CHAR(r.rated_at, 'YYYYMMDD')::INT, TO_CHAR(r.rated_at, 'HH24MISS')::INT, r.rating,
        COUNT(*) OVER (PARTITION BY r.movie_id),
        r.rating / 5 * 100 as rating_percentage
    FROM {{ ref('stg_ratings') }} r
    JOIN {{ ref('dim_user') }} du ON du.user_id = r.user_id
    JOIN {{ ref('dim_movie') }} dm ON dm.movie_id = r.movie_id;