select 
        trim(id)::INT AS age_group_id,
        trim(name) as name
from {{source('bronze','age_group')}}