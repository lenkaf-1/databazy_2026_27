WITH customer_addresses AS (
    SELECT DISTINCT
        address AS address_name,
        city AS city_name,
        postal_code,
        country AS country_name
    FROM {{ ref('stg_customers') }}
    WHERE country IS NOT NULL
)
SELECT
    ROW_NUMBER() OVER (
        ORDER BY city.city_sk, COALESCE(address_name, '')
    )::INT AS address_sk,
    a.address_name,
    city.city_sk
FROM customer_addresses AS a
JOIN {{ ref('dim_country') }} AS country
    ON country.country_name = a.country_name
JOIN {{ ref('dim_city') }} AS city
    ON city.city_name IS NOT DISTINCT FROM a.city_name
    AND city.postal_code IS NOT DISTINCT FROM a.postal_code
    AND city.country_sk = country.country_sk
