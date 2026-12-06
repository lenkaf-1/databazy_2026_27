SELECT
    ROW_NUMBER() OVER (ORDER BY category_id)::INT AS category_sk,
    category_id,
    category_name,
    description
FROM {{ ref('stg_categories') }}
