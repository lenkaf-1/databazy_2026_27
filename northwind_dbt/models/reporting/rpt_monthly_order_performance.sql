-- Active: 1795885480548@@127.0.0.1@5432@northwind_dbt
SELECT
    DATE_TRUNC('month', date.full_date)::DATE AS month_start,
    COUNT(DISTINCT fact.order_id) AS order_count,
    SUM(fact.quantity) AS quantity_sold,
    ROUND(SUM(fact.line_total), 2) AS estimated_revenue
FROM {{ ref('fact_orders') }} AS fact
JOIN {{ ref('dim_date') }} AS date
    ON date.date_id = fact.date_id
GROUP BY
    DATE_TRUNC('month', date.full_date)::DATE
