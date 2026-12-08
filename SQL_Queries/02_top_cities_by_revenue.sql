SELECT customers.customer_city, 
       COUNT(DISTINCT orders.order_id) AS orders, 
       COUNT(DISTINCT customers.customer_unique_id) AS total_customers, 
       ROUND(SUM(order_items.price), 2) AS total_revenue,
       ROUND(AVG(order_items.price), 2) AS avg_order_value,
       ROUND(100.0 * (SUM(order_items.price) / SUM(SUM(order_items.price)) OVER()), 2) AS percentage_of_sales
From customers
INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN order_items ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'delivered'
GROUP BY customers.customer_city
ORDER BY total_revenue DESC
LIMIT 10;