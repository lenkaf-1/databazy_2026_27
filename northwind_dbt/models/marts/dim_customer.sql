WITH customer_locations AS (
    SELECT
        c.*,
        address.address_sk
    FROM {{ ref('stg_customers') }} AS c
    LEFT JOIN {{ ref('dim_country') }} AS country
        ON country.country_name = c.country
    LEFT JOIN {{ ref('dim_city') }} AS city
        ON city.city_name IS NOT DISTINCT FROM c.city
        AND city.postal_code IS NOT DISTINCT FROM c.postal_code
        AND city.country_sk = country.country_sk
    LEFT JOIN {{ ref('dim_address') }} AS address
        ON address.address_name IS NOT DISTINCT FROM c.address
        AND address.city_sk = city.city_sk
)
SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id)::INT AS customer_sk,
    customer_id,
    customer_name,
    contact_name,
    address_sk
FROM customer_locations
