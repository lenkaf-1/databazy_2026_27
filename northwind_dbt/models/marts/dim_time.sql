WITH order_times AS (
    SELECT DISTINCT order_timestamp::TIME AS full_time
    FROM {{ ref('stg_orders') }}
    WHERE order_timestamp IS NOT NULL
),
parts AS (
    SELECT
        full_time,
        EXTRACT(HOUR FROM full_time)::INT AS hour_id,
        EXTRACT(MINUTE FROM full_time)::INT AS minute,
        FLOOR(EXTRACT(SECOND FROM full_time))::INT AS second
    FROM order_times
)
SELECT
    TO_CHAR(full_time, 'HH24MISS')::INT AS time_id,
    full_time,
    hour_id,
    minute,
    second,
    CASE
        WHEN hour_id BETWEEN 5 AND 11 THEN 1
        WHEN hour_id BETWEEN 12 AND 17 THEN 2
        WHEN hour_id BETWEEN 18 AND 21 THEN 3
        ELSE 4
    END AS part_of_day_id
FROM parts
