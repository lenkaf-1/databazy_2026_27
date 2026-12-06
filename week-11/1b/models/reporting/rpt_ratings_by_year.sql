select
    d.year,
    count(*) as rating_count,
    round(avg(f.rating)::numeric, 2) as average_rating,
    count(distinct f.user_id) as distinct_users,
    count(distinct f.isbn) as distinct_books
from {{ ref('fact_rating') }} as f
inner join {{ ref('dim_date') }} as d
    on f.date_id = d.date_id
group by d.year