SELECT
    day_id,
    day_name
FROM (
    VALUES
        (1, 'Monday'),
        (2, 'Tuesday'),
        (3, 'Wednesday'),
        (4, 'Thursday'),
        (5, 'Friday'),
        (6, 'Saturday'),
        (7, 'Sunday')
) AS days(day_id, day_name)
