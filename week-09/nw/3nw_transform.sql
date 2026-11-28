CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS gold.dim_customer (
    customer_sk INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    customer_name TEXT NOT NULL,
    contact_name TEXT,
    address TEXT,
    city TEXT,
    postal_code TEXT,
    country TEXT
);

CREATE TABLE IF NOT EXISTS gold.dim_employee (
    employee_sk INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id INT NOT NULL UNIQUE,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    birthdate DATE,
    photo TEXT,
    notes TEXT
);

CREATE TABLE IF NOT EXISTS gold.dim_product (
    product_sk INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    product_name TEXT NOT NULL,
    supplier_id INT,
    supplier_name TEXT,
    category_id INT,
    category_name TEXT,
    unit TEXT,
    unit_price NUMERIC(10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_shipper (
    shipper_sk INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipper_id INT NOT NULL UNIQUE,
    shipper_name TEXT NOT NULL,
    phone TEXT
);

CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    day INT NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    week INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    quarter INT NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.fact_sales (
    order_detail_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    customer_sk INT NOT NULL REFERENCES gold.dim_customer (customer_sk),
    employee_sk INT NOT NULL REFERENCES gold.dim_employee (employee_sk),
    product_sk INT NOT NULL REFERENCES gold.dim_product (product_sk),
    shipper_sk INT NOT NULL REFERENCES gold.dim_shipper (shipper_sk),
    date_id INT NOT NULL REFERENCES gold.dim_date (date_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_fact_sales_customer_sk
    ON gold.fact_sales (customer_sk);

CREATE INDEX IF NOT EXISTS idx_fact_sales_employee_sk
    ON gold.fact_sales (employee_sk);

CREATE INDEX IF NOT EXISTS idx_fact_sales_product_sk
    ON gold.fact_sales (product_sk);

CREATE INDEX IF NOT EXISTS idx_fact_sales_shipper_sk
    ON gold.fact_sales (shipper_sk);

CREATE INDEX IF NOT EXISTS idx_fact_sales_date_id
    ON gold.fact_sales (date_id);

BEGIN;

TRUNCATE gold.fact_sales,
    gold.dim_customer,
    gold.dim_employee,
    gold.dim_product,
    gold.dim_shipper,
    gold.dim_date
RESTART IDENTITY;

INSERT INTO gold.dim_customer (
    customer_id,
    customer_name,
    contact_name,
    address,
    city,
    postal_code,
    country
)
SELECT
    customer_id,
    customer_name,
    contact_name,
    address,
    city,
    postal_code,
    country
FROM silver.stg_customers
ORDER BY customer_id;

INSERT INTO gold.dim_employee (
    employee_id,
    first_name,
    last_name,
    birthdate,
    photo,
    notes
)
SELECT
    employee_id,
    first_name,
    last_name,
    birthdate::DATE,
    photo,
    notes
FROM silver.stg_employees
ORDER BY employee_id;

INSERT INTO gold.dim_product (
    product_id,
    product_name,
    supplier_id,
    supplier_name,
    category_id,
    category_name,
    unit,
    unit_price
)
SELECT
    p.product_id,
    p.product_name,
    p.supplier_id,
    COALESCE(s.supplier_name, 'unknown'),
    p.category_id,
    COALESCE(c.category_name, 'unknown'),
    p.unit,
    p.price
FROM silver.stg_products p
LEFT JOIN silver.stg_suppliers s
    ON s.supplier_id = p.supplier_id
LEFT JOIN silver.stg_categories c
    ON c.category_id = p.category_id
ORDER BY p.product_id;

INSERT INTO gold.dim_shipper (
    shipper_id,
    shipper_name,
    phone
)
SELECT
    shipper_id,
    shipper_name,
    phone
FROM silver.stg_shippers
ORDER BY shipper_id;

INSERT INTO gold.dim_date (
    date_id,
    full_date,
    day,
    month,
    year,
    day_of_week,
    day_name,
    week,
    month_name,
    quarter
)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d::DATE,
    EXTRACT(DAY FROM d)::INT,
    EXTRACT(MONTH FROM d)::INT,
    EXTRACT(YEAR FROM d)::INT,
    EXTRACT(ISODOW FROM d)::INT,
    TRIM(TO_CHAR(d, 'Day')),
    EXTRACT(WEEK FROM d)::INT,
    TRIM(TO_CHAR(d, 'Month')),
    EXTRACT(QUARTER FROM d)::INT
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE::TIMESTAMP FROM silver.stg_orders),
    (SELECT MAX(order_date)::DATE::TIMESTAMP FROM silver.stg_orders),
    INTERVAL '1 day'
) AS days(d);

INSERT INTO gold.fact_sales (
    order_detail_id,
    order_id,
    customer_sk,
    employee_sk,
    product_sk,
    shipper_sk,
    date_id,
    quantity,
    unit_price,
    line_total
)
SELECT
    od.order_detail_id,
    o.order_id,
    dc.customer_sk,
    de.employee_sk,
    dp.product_sk,
    ds.shipper_sk,
    dd.date_id,
    od.quantity,
    dp.unit_price,
    (od.quantity * dp.unit_price)::NUMERIC(12, 2)
FROM silver.stg_orderdetails od
JOIN silver.stg_orders o
    ON o.order_id = od.order_id
JOIN gold.dim_customer dc
    ON dc.customer_id = o.customer_id
JOIN gold.dim_employee de
    ON de.employee_id = o.employee_id
JOIN gold.dim_product dp
    ON dp.product_id = od.product_id
JOIN gold.dim_shipper ds
    ON ds.shipper_id = o.shipper_id
JOIN gold.dim_date dd
    ON dd.full_date = o.order_date::DATE
ORDER BY od.order_detail_id;

COMMIT;