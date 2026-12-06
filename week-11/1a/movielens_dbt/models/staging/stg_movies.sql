SELECT 
    trim(id)::INT AS movie_id,
    Trim(title) AS  title,
    trim(release_year)::INT AS release_year
FROM {{source('bronze','movies')}}