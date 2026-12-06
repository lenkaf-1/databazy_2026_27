with book_metrics as (
    select
        b.isbn,
        b.title,
        b.author,
        count(*) as rating_count,
        round(avg(f.rating)::numeric, 2) as average_rating,
        count(distinct f.user_id) as distinct_users
    from {{ ref('fact_rating') }} as f
    inner join {{ ref('dim_book') }} as b
        on f.isbn = b.isbn
    group by b.isbn, b.title, b.author
),
ranked_books as (
    select
        *,
        row_number() over (
            order by rating_count desc, average_rating desc, title, isbn
        ) as book_rank
    from book_metrics
)
select
    book_rank,
    isbn,
    title,
    author,
    rating_count,
    average_rating,
    distinct_users
from ranked_books
where book_rank <= 10