SELECT
    part_of_day_id,
    part_of_day
FROM (
    VALUES
        (1, 'Morning'),
        (2, 'Afternoon'),
        (3, 'Evening'),
        (4, 'Night')
) AS parts(part_of_day_id, part_of_day)
