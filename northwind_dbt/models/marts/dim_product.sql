SELECT
    ROW_NUMBER() OVER (ORDER BY p.product_id)::INT AS product_sk,
    p.product_id,
    p.product_name,
    category.category_sk,
    supplier.supplier_sk,
    p.unit,
    p.unit_price
FROM {{ ref('stg_products') }} AS p
JOIN {{ ref('dim_category') }} AS category
    ON category.category_id = p.category_id
JOIN {{ ref('dim_supplier') }} AS supplier
    ON supplier.supplier_id = p.supplier_id
