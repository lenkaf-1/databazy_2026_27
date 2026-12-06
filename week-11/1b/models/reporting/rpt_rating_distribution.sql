with rating_counts as (
    select
        rating::integer as rating,
        count(*) as rating_count
    from {{ ref('fact_rating') }}
    group by rating::integer
)
select
    rating,
    rating_count,
    round(
        100.0 * rating_count / nullif(sum(rating_count) over (), 0),
        2
    ) as percentage
from rating_counts