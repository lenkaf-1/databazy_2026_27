select
    case
        when btrim(user_id) ~ '^[0-9]+$' then btrim(user_id)::integer
    end as user_id,
    nullif(btrim(fname), '') as first_name,
    nullif(btrim(lname), '') as last_name,
    case
        when btrim(age) ~ '^[0-9]+$' then btrim(age)::integer
    end as age,
    nullif(lower(btrim(gender)), '') as gender,
    case
        when btrim(occupation_id) ~ '^[0-9]+$' then btrim(occupation_id)::integer
    end as occupation_id,
    case
        when btrim(education_id) ~ '^[0-9]+$' then btrim(education_id)::integer
    end as education_id
from {{ source('amazonbooks_bronze', 'users') }}