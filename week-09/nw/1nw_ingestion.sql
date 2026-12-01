-- Active: 1795885480548@@127.0.0.1@5432@northwind_elt

--CREATE DATABASE northwind_elt;
\set ON_ERROR_STOP ON
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

create table if not exists bronze.categories(
    categoryid TEXT, 
    categoryname TEXT,
    description TEXT, 
    _source_file TEXT DEFAULT 'categories.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.customers(
    customerid TEXT, 
    customername TEXT,
    contactname TEXT, 
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT,
    _source_file TEXT DEFAULT 'customers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.employees(
    employeeid TEXT, 
    lastname TEXT,
    firstname TEXT,
    birthdate TEXT,
    photo TEXT,
    notes TEXT,
    _source_file TEXT DEFAULT 'employees.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.orderdetails(
    orderdetailid TEXT,
    orderid TEXT,
    productid TEXT,
    quantity TEXT,
    _source_file TEXT DEFAULT 'orderdetails.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.orders(
    orderid TEXT,
    customerid TEXT,
    employeeid TEXT,
    orderdate TEXT,
    shipperid TEXT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.products(
    productid TEXT,
    productname TEXT,
    supplierid TEXT,
    categoryid TEXT,
    unit TEXT,
    price TEXT,
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.shippers(
    shipperid TEXT,
    shippername TEXT,
    phone TEXT,
    _source_file TEXT DEFAULT 'shippers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.suppliers(
    supplierid TEXT,
    suppliername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT,
    phone TEXT,
    _source_file TEXT DEFAULT 'suppliers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

begin;

TRUNCATE TABLE
    bronze.categories,
    bronze.customers,
    bronze.employees,
    bronze.orderdetails,
    bronze.orders,
    bronze.products,
    bronze.shippers,
    bronze.suppliers;

\copy bronze.categories (categoryid, categoryname, description) FROM 'data2/categories.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\copy bronze.customers (customerid, customername, contactname, address, city, postalcode, country) FROM 'data2/customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\copy bronze.employees (employeeid, lastname, firstname, birthdate, photo, notes) FROM 'data2/employees.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\copy bronze.orderdetails (orderdetailid, orderid, productid, quantity) FROM 'data2/orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\copy bronze.orders (orderid, customerid, employeeid, orderdate, shipperid) FROM 'data2/orders.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\copy bronze.products (productid, productname, supplierid, categoryid, unit, price) FROM 'data2/products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\copy bronze.shippers (shipperid, shippername, phone) FROM 'data2/shippers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\copy bronze.suppliers (supplierid, suppliername, contactname, address, city, postalcode, country, phone) FROM 'data2/suppliers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')

commit;