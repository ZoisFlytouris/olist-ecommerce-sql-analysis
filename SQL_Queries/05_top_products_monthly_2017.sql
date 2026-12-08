SELECT order_items.product_id,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '01' THEN order_items.price ELSE 0 END), 2) AS jan,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '02' THEN order_items.price ELSE 0 END), 2) AS feb,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '03' THEN order_items.price ELSE 0 END), 2) AS mar,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '04' THEN order_items.price ELSE 0 END), 2) AS apr,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '05' THEN order_items.price ELSE 0 END), 2) AS may,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '06' THEN order_items.price ELSE 0 END), 2) AS jun,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '07' THEN order_items.price ELSE 0 END), 2) AS jul,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '08' THEN order_items.price ELSE 0 END), 2) AS aug,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '09' THEN order_items.price ELSE 0 END), 2) AS sep,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '10' THEN order_items.price ELSE 0 END), 2) AS oct,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '11' THEN order_items.price ELSE 0 END), 2) AS nov,
       ROUND(SUM(CASE WHEN strftime('%m', orders.order_purchase_timestamp) = '12' THEN order_items.price ELSE 0 END), 2) AS dec,
       ROUND(SUM(order_items.price), 2) AS total
FROM order_items 
INNER JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.order_status = 'delivered'
  AND orders.order_purchase_timestamp >= '2017-01-01'
  AND orders.order_purchase_timestamp <  '2018-01-01'
GROUP BY order_items.product_id
ORDER BY total DESC;