SELECT strftime('%Y', orders.order_purchase_timestamp) AS order_year,
       strftime('%m', orders.order_purchase_timestamp) AS order_month,
       COUNT(orders.order_id) AS total_customers,
       ROUND(SUM(price), 2) AS total_sales,
       SUM(order_item_id) AS total_quantity
From customers
INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN order_items ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'delivered'
GROUP BY order_month, order_year
ORDER BY order_year ASC, order_month ASC;