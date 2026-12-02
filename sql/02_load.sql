USE SCHEMA ECOMMERCE_DEMO.RAW;
COPY INTO customers FROM @csv_stage/customers.csv ON_ERROR=ABORT_STATEMENT;
COPY INTO products FROM @csv_stage/products.csv ON_ERROR=ABORT_STATEMENT;
COPY INTO orders FROM @csv_stage/orders.csv ON_ERROR=ABORT_STATEMENT;
