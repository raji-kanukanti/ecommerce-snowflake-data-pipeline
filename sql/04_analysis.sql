USE SCHEMA ECOMMERCE_DEMO.MART;
SELECT COUNT(*) orders,SUM(revenue) revenue,COUNT_IF(status='Returned') returns FROM sales;
SELECT category,SUM(revenue) revenue FROM sales GROUP BY category ORDER BY revenue DESC;
WITH monthly AS (SELECT DATE_TRUNC('MONTH',order_date) month,SUM(revenue) revenue FROM sales GROUP BY 1), trends AS (SELECT *,LAG(revenue) OVER(ORDER BY month) prior FROM monthly) SELECT *,ROUND(100*(revenue-prior)/NULLIF(prior,0),2) growth_pct FROM trends;
WITH totals AS (SELECT customer_id,SUM(revenue) revenue FROM sales GROUP BY 1) SELECT *,RANK() OVER(ORDER BY revenue DESC) customer_rank FROM totals QUALIFY customer_rank<=10;
SELECT *,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date DESC,order_id DESC) rn FROM sales QUALIFY rn=1;
SELECT city,SUM(revenue) revenue FROM sales GROUP BY city HAVING SUM(revenue)>100000;
SELECT category,ROUND(100*COUNT_IF(status='Returned')/NULLIF(COUNT_IF(status IN ('Delivered','Returned')),0),2) return_pct FROM sales GROUP BY category;
SELECT customer_id,SUM(revenue) revenue FROM sales GROUP BY customer_id HAVING SUM(revenue)>(SELECT AVG(total) FROM (SELECT SUM(revenue) total FROM sales GROUP BY customer_id));
SELECT c.customer_id,COUNT(o.order_id) order_count FROM ECOMMERCE_DEMO.RAW.customers c LEFT JOIN ECOMMERCE_DEMO.RAW.orders o USING(customer_id) GROUP BY 1;
-- Export for Excel:
SELECT order_id,customer_id,product_id,order_date,quantity,status,city,category,unit_price,revenue FROM sales ORDER BY order_id;
