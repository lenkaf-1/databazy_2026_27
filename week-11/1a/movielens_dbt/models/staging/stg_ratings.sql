SELECT
    trim(id)::int as rating_id,
    trim(user_id)::INT as user_id, 
    trim(movie_id)::INT as movie_id,
    trim(rating)::NUMERIC(2,1) as rating,
    trim(rated_at)::TIMESTAMP as rated_at
FROM {{source('bronze','ratings')}}