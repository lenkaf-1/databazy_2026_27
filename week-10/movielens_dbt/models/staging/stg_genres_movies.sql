SELECT 
    trim(id)::INT AS genre_movie_id,
    trim(movie_id)::int as  movie_id,
    trim(genre_id)::int as genre_id
from {{source('bronze','genres_movies')}}