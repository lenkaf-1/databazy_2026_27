SELECT
    ROW_NUMBER() OVER (ORDER BY country_name)::INT AS country_sk,
    country_name
FROM (
    SELECT DISTINCT country AS country_name
    FROM {{ ref('stg_customers') }}
    WHERE country IS NOT NULL
) AS countries
