with source_rows as (
    select
        nullif(btrim(isbn), '') as isbn,
        nullif(btrim(title), '') as title,
        nullif(btrim(author), '') as author,
        nullif(btrim(year), '') as source_year,
        nullif(btrim(publisher), '') as publisher
    from {{ source('amazonbooks_bronze', 'books') }}
),
ranked_books as (
    select
        *,
        row_number() over (
            partition by isbn
            order by
                (title is null),
                (author is null),
                (publisher is null),
                title,
                author,
                source_year,
                publisher
        ) as duplicate_rank
    from source_rows
    where isbn is not null
)
select
    isbn,
    title,
    author,
    case
        when source_year ~ '^[0-9]{1,4}$' then
            case
                when source_year::integer between 1000 and extract(year from current_date)::integer
                    then source_year::integer
            end
    end as release_year,
    publisher
from ranked_books
where duplicate_rank = 1