with rating_times as (
    select distinct rated_at::time as time_of_day
    from {{ ref('stg_ratings') }}
    where rated_at is not null
)
select
    to_char(time_of_day, 'HH24MISS')::integer as time_id,
    time_of_day,
    extract(hour from time_of_day)::integer as hour,
    extract(minute from time_of_day)::integer as minute,
    extract(second from time_of_day)::integer as second
from rating_times