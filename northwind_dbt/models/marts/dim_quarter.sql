SELECT
    quarter_id,
    'Q' || quarter_id::TEXT AS quarter_label
FROM GENERATE_SERIES(1, 4) AS quarters(quarter_id)
