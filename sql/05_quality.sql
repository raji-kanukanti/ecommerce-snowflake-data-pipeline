USE SCHEMA ECOMMERCE_DEMO.RAW;
SELECT COUNT(*) rows,COUNT(DISTINCT order_id) unique_orders FROM orders;
SELECT o.* FROM orders o LEFT JOIN customers c USING(customer_id) LEFT JOIN products p USING(product_id) WHERE c.customer_id IS NULL OR p.product_id IS NULL OR o.quantity<=0 OR o.order_date IS NULL;
SELECT order_id,COUNT(*) FROM orders GROUP BY 1 HAVING COUNT(*)>1;
SELECT (SELECT COUNT(*) FROM orders) raw_count,(SELECT COUNT(*) FROM ECOMMERCE_DEMO.MART.sales) mart_count;
