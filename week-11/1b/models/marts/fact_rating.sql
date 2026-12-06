select
    r.rating_id,
    r.user_id,
    r.isbn,
    d.date_id,
    t.time_id,
    r.rating,
    r.rated_at
from {{ ref('stg_ratings') }} as r
inner join {{ ref('dim_user') }} as u
    on r.user_id = u.user_id
inner join {{ ref('dim_book') }} as b
    on r.isbn = b.isbn
inner join {{ ref('dim_date') }} as d
    on r.rated_at::date = d.calendar_date
inner join {{ ref('dim_time') }} as t
    on r.rated_at::time = t.time_of_day