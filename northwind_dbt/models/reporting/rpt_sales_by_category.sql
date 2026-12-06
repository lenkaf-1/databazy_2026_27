SELECT
    category.category_name,
    COUNT(DISTINCT fact.order_id) AS orders_count,
    SUM(fact.quantity) AS units_sold,
    ROUND(SUM(fact.line_total), 2) AS estimated_revenue
FROM {{ ref('fact_orders') }} AS fact
JOIN {{ ref('dim_product') }} AS product
    ON product.product_sk = fact.product_sk
JOIN {{ ref('dim_category') }} AS category
    ON category.category_sk = product.category_sk
GROUP BY
    category.category_sk,
    category.category_name
