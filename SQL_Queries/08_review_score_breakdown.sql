SELECT product_id,
       SUM(CASE WHEN review_score = '5' THEN 1 ELSE 0 END) AS five_star,
       SUM(CASE WHEN review_score = '4' THEN 1 ELSE 0 END) AS four_star,
       SUM(CASE WHEN review_score = '3' THEN 1 ELSE 0 END) AS three_star,
       SUM(CASE WHEN review_score = '2' THEN 1 ELSE 0 END) AS two_star,
       SUM(CASE WHEN review_score = '1' THEN 1 ELSE 0 END) AS one_star,
       COUNT(*) AS total_reviews,
       ROUND(AVG(review_score), 2) AS avg_reviews
FROM order_reviews
JOIN orders ON order_reviews.order_id = orders.order_id
JOIN order_items ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'delivered'
GROUP BY product_id
HAVING COUNT(*) >= 30
ORDER BY avg_reviews DESC;