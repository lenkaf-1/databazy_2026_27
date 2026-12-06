with rating_dates as (
    select distinct rated_at::date as calendar_date
    from {{ ref('stg_ratings') }}
    where rated_at is not null
)
select
    to_char(calendar_date, 'YYYYMMDD')::integer as date_id,
    calendar_date,
    extract(year from calendar_date)::integer as year,
    extract(quarter from calendar_date)::integer as quarter,
    extract(month from calendar_date)::integer as month,
    trim(to_char(calendar_date, 'Month')) as month_name,
    extract(day from calendar_date)::integer as day_of_month,
    extract(isodow from calendar_date)::integer as day_of_week,
    trim(to_char(calendar_date, 'Day')) as day_name
from rating_dates