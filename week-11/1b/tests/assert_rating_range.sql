select rating_id, rating
from {{ ref('fact_rating') }}
where rating < 1 or rating > 5