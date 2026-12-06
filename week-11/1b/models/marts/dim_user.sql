select
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    u.gender,
    u.occupation_id,
    o.occupation_name,
    u.education_id,
    e.education_level
from {{ ref('stg_users') }} as u
left join {{ ref('stg_occupations') }} as o
    on u.occupation_id = o.occupation_id
left join {{ ref('stg_education_levels') }} as e
    on u.education_id = e.education_id