CREATE DATABASE IF NOT EXISTS ECOMMERCE_DEMO;
CREATE SCHEMA IF NOT EXISTS ECOMMERCE_DEMO.RAW;
USE SCHEMA ECOMMERCE_DEMO.RAW;
CREATE TABLE IF NOT EXISTS customers(customer_id INT PRIMARY KEY, city VARCHAR);
CREATE TABLE IF NOT EXISTS products(product_id INT PRIMARY KEY, category VARCHAR, unit_price NUMBER(12,2));
CREATE TABLE IF NOT EXISTS orders(order_id INT PRIMARY KEY, customer_id INT REFERENCES customers(customer_id), product_id INT REFERENCES products(product_id), order_date DATE, quantity INT, status VARCHAR);
CREATE FILE FORMAT IF NOT EXISTS csv_format TYPE=CSV SKIP_HEADER=1 FIELD_OPTIONALLY_ENCLOSED_BY='"';
CREATE STAGE IF NOT EXISTS csv_stage FILE_FORMAT=csv_format;
-- Upload the three cleaned CSVs to csv_stage using Snowsight or load them directly into their tables.
-- Run 02_load only if using the stage method.
