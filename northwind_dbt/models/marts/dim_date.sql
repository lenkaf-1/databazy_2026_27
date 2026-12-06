SELECT
    TO_CHAR(d::DATE, 'YYYYMMDD')::INT AS date_id,
    d::DATE AS full_date,
    EXTRACT(DAY FROM d)::INT AS day,
    EXTRACT(WEEK FROM d)::INT AS week,
    EXTRACT(YEAR FROM d)::INT AS year,
    EXTRACT(ISODOW FROM d)::INT AS day_id,
    EXTRACT(QUARTER FROM d)::INT AS quarter_id,
    EXTRACT(MONTH FROM d)::INT AS month_id
FROM GENERATE_SERIES(
    (SELECT MIN(order_timestamp)::DATE::TIMESTAMP FROM {{ ref('stg_orders') }}),
    (SELECT MAX(order_timestamp)::DATE::TIMESTAMP FROM {{ ref('stg_orders') }}),
    INTERVAL '1 day'
) AS dates(d)
