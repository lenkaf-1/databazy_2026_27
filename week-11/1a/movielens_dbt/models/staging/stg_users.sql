SELECT 
    trim(id)::INT AS USER_ID,
    Trim(age)::INT AS age,
    UPPER(TRIM(gender)) AS gender,
    TRIM(occupation_id)::INT AS occupation_id,
    TRIM(zip_code) AS zip_code
FROM {{source('bronze','users')}}