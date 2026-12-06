select 
        trim(id)::INT AS age_group_id,
        trim(name) as age_group_name
from {{source('bronze','age_group')}}