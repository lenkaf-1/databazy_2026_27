SELECT
    ROW_NUMBER() OVER (ORDER BY m.movie_id)::INT AS movie_sk,
    m.movie_id,
    m.title,
    m.release_year,
    COALESCE(g.genre_name, 'unknown') AS genre_name
FROM {{ ref('stg_movies') }} AS m
    LEFT JOIN (
        SELECT
            gm.movie_id,
            STRING_AGG(
                g.genre_name,
                ', '
                ORDER BY g.genre_name
            ) AS genre_name
        FROM {{ ref('stg_genres_movies') }} AS gm
            JOIN {{ ref('stg_genres') }} AS g ON g.genre_id = gm.genre_id
        GROUP BY
            gm.movie_id
    ) g ON g.movie_id = m.movie_id