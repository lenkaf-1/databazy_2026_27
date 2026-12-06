with parsed_ratings as (
    select
        nullif(btrim(isbn), '') as isbn,
        case
            when btrim(user_id) ~ '^[0-9]+$' then btrim(user_id)::integer
        end as user_id,
        case
            when btrim(rating) ~ '^[0-9]+([.][0-9]+)?$' then btrim(rating)::double precision
        end as rating,
        case
            when btrim(datetime) ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
                then btrim(datetime)::timestamp
        end as rated_at
    from {{ source('amazonbooks_bronze', 'ratings') }}
)
select
    row_number() over (
        order by rated_at, user_id, isbn, rating
    ) as rating_id,
    user_id,
    isbn,
    rating,
    rated_at
from parsed_ratings