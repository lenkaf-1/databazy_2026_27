select
    case
        when btrim(occupation_id) ~ '^[0-9]+$' then btrim(occupation_id)::integer
    end as occupation_id,
    nullif(btrim(name), '') as occupation_name
from {{ source('amazonbooks_bronze', 'occupations') }}