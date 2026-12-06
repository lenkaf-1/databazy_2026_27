SELECT
    customer.customer_id,
    customer.customer_name,
    COALESCE(country.country_name, 'Unknown') AS country_name,
    COUNT(DISTINCT fact.order_id) AS orders_count,
    ROUND(SUM(fact.line_total), 2) AS estimated_revenue
FROM {{ ref('fact_orders') }} AS fact
JOIN {{ ref('dim_customer') }} AS customer
    ON customer.customer_sk = fact.customer_sk
LEFT JOIN {{ ref('dim_address') }} AS address
    ON address.address_sk = customer.address_sk
LEFT JOIN {{ ref('dim_city') }} AS city
    ON city.city_sk = address.city_sk
LEFT JOIN {{ ref('dim_country') }} AS country
    ON country.country_sk = city.country_sk
GROUP BY
    customer.customer_id,
    customer.customer_name,
    country.country_name
