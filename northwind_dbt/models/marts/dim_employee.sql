SELECT
    ROW_NUMBER() OVER (ORDER BY employee_id)::INT AS employee_sk,
    employee_id,
    first_name,
    last_name,
    birthdate::DATE AS birthdate
FROM {{ ref('stg_employees') }}
