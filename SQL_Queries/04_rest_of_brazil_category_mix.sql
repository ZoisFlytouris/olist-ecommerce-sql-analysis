SELECT products.product_category_name, 
       customers.customer_city,
       COUNT(*) AS amount,
       ROUND(SUM(order_items.price), 2) AS revenue,
       ROUND(AVG(order_items.price), 2) AS avg_order_value,
       ROUND(100.0 * (SUM(order_items.price) / SUM(SUM(order_items.price)) OVER()), 2) AS percentage_of_sales
From customers
INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN order_items ON orders.order_id = order_items.order_id
INNER JOIN products ON order_items.product_id = products.product_id
WHERE orders.order_status = 'delivered' 
      AND customers.customer_city <> 'sao paulo'
GROUP BY products.product_category_name
ORDER BY revenue DESC;