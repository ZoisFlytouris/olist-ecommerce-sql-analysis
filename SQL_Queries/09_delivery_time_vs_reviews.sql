SELECT product_id,
       ROUND(AVG(review_score), 2) AS avg_reviews,
       ROUND(AVG(strftime('%j', orders.order_delivered_customer_date) - strftime('%j', orders.order_purchase_timestamp))) AS date_difference
FROM order_reviews
JOIN orders ON order_reviews.order_id = orders.order_id
JOIN order_items ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'delivered'
GROUP BY product_id
HAVING COUNT(*) >= 30
ORDER BY avg_reviews DESC;
