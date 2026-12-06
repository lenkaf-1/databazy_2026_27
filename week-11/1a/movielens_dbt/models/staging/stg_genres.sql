-- Active: 1795885480548@@127.0.0.1@5432@movielens_dbt
SELECT 
    trim(id)::INT AS genre_id,
    trim(name) as genre_name
from {{source('bronze','genres')}}