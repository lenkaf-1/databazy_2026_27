WITH customer_cities AS (
    SELECT DISTINCT
        city AS city_name,
        postal_code,
        country AS country_name
    FROM {{ ref('stg_customers') }}
    WHERE country IS NOT NULL
)
SELECT
    ROW_NUMBER() OVER (
        ORDER BY country_sk, city_name, COALESCE(postal_code, '')
    )::INT AS city_sk,
    c.city_name,
    c.postal_code,
    country.country_sk
FROM customer_cities AS c
JOIN {{ ref('dim_country') }} AS country
    ON country.country_name = c.country_name
