select
    case
        when btrim(education_id) ~ '^[0-9]+$' then btrim(education_id)::integer
    end as education_id,
    nullif(btrim(name), '') as education_level
from {{ source('amazonbooks_bronze', 'education_levels') }}