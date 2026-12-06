SELECT
    ROW_NUMBER() OVER (ORDER BY supplier_id)::INT AS supplier_sk,
    supplier_id,
    supplier_name,
    contact_name,
    address,
    city,
    postal_code,
    country,
    phone
FROM {{ ref('stg_suppliers') }}
