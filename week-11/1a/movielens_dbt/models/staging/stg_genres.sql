SELECT 
    trim(id)::INT AS genre_id,
    trim(name) as genre_name
from {{source('bronze','genres')}}