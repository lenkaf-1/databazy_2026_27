SELECT
    hour_id,
    hour_id AS hour_24,
    CASE
        WHEN hour_id = 0 THEN 12
        WHEN hour_id > 12 THEN hour_id - 12
        ELSE hour_id
    END AS hour_12,
    CASE WHEN hour_id < 12 THEN 'AM' ELSE 'PM' END AS am_pm
FROM GENERATE_SERIES(0, 23) AS hours(hour_id)
