SELECT
    ROW_NUMBER() OVER (ORDER BY shipper_id)::INT AS shipper_sk,
    shipper_id,
    shipper_name,
    phone
FROM {{ ref('stg_shippers') }}
