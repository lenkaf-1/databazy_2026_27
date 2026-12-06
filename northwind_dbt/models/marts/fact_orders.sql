SELECT
    od.order_detail_id,
    o.order_id,
    customer.customer_sk,
    employee.employee_sk,
    shipper.shipper_sk,
    product.product_sk,
    date.date_id,
    time.time_id,
    od.quantity,
    product.unit_price,
    (od.quantity * product.unit_price)::NUMERIC(12, 2) AS line_total
FROM {{ ref('stg_order_details') }} AS od
JOIN {{ ref('stg_orders') }} AS o
    ON o.order_id = od.order_id
JOIN {{ ref('dim_customer') }} AS customer
    ON customer.customer_id = o.customer_id
JOIN {{ ref('dim_employee') }} AS employee
    ON employee.employee_id = o.employee_id
JOIN {{ ref('dim_shipper') }} AS shipper
    ON shipper.shipper_id = o.shipper_id
JOIN {{ ref('dim_product') }} AS product
    ON product.product_id = od.product_id
JOIN {{ ref('dim_date') }} AS date
    ON date.full_date = o.order_timestamp::DATE
JOIN {{ ref('dim_time') }} AS time
    ON time.full_time = o.order_timestamp::TIME
