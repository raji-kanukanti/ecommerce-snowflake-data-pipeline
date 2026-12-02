CREATE SCHEMA IF NOT EXISTS ECOMMERCE_DEMO.MART;
CREATE OR REPLACE VIEW ECOMMERCE_DEMO.MART.sales AS
SELECT o.*, c.city,p.category,p.unit_price, CASE WHEN o.status='Delivered' THEN o.quantity*p.unit_price ELSE 0 END AS revenue
FROM ECOMMERCE_DEMO.RAW.orders o INNER JOIN ECOMMERCE_DEMO.RAW.customers c USING(customer_id) INNER JOIN ECOMMERCE_DEMO.RAW.products p USING(product_id);
