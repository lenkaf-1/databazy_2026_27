CREATE SCHEMA if not exists silver;

CREATE VIEW silver.stg_users as 
SELECT 
    trim(id)::INT AS USER_ID,
    Trim(age)::INT AS age,
    UPPER(TRIM(gender)) AS gender,
    TRIM(occupation_id)::INT AS ocupation_ID,
    TRIM(zip_code) AS zip_code
FROM bronze.users;

CREATE VIEW silver.stg_movies as 
SELECT 
    trim(id)::INT AS movie_id,
    Trim(title) AS  title,
    trim(release_year)::INT AS release_year
FROM bronze.movies;

create view silver.stg_ratings as 
SELECT
    trim(id)::int as rating_id,
    trim(user_id)::INT as user_id, 
    trim(movie_id)::INT as movie_id,
    trim(rating)::NUMERIC(2,1) as rating,
    trim(rated_at)::TIMESTAMP as rated_at
FROM bronze.ratings;

create view silver.stg_occupations as 
SELECT 
    trim(id)::INT AS age_group_id,
    trim(name) as age_group_name
from bronze.age_group;

create view silver.stg_genres as 
SELECT 
    trim(id)::INT AS genre_id,
    trim(name) as genre_name
from bronze.genres;

create view silver.stg_genres_movies as 
SELECT 
    trim(id)::INT AS genre_movie_id,
    trim(movie_id)::int as  movie_id,
    trim(genre_id)::int as genre_id
from bronze.genres_movies;

select * from silver.stg_movies order by movie_id limit 10;