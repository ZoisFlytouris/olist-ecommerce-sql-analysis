WITH order_cte AS (SELECT order_id,
       MAX(CASE WHEN payment_type = 'voucher' THEN 1 ELSE 0 END) AS has_voucher,
       SUM(payment_value) AS order_paid
FROM order_payments
GROUP BY order_id)
SELECT has_voucher,
       COUNT(*) AS orders,
       ROUND(100.0 * SUM(CASE WHEN orders.order_status = 'canceled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancel_rate_percentage
FROM order_cte
JOIN orders ON order_cte.order_id = orders.order_id
WHERE orders.order_status IN ('delivered', 'canceled')
GROUP BY has_voucher;