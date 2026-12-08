SELECT payment_type,
       SUM(CASE WHEN orders.order_status = 'delivered' THEN 1 ELSE 0 END) AS delivered_amount,
       ROUND(SUM(CASE WHEN orders.order_status = 'delivered' THEN payment_value ELSE 0 END), 2) AS delivered_total,
       ROUND(AVG(CASE WHEN orders.order_status = 'delivered' THEN payment_value END), 2) AS delivered_avg,
       SUM(CASE WHEN orders.order_status = 'canceled' THEN 1 ELSE 0 END) AS canceled_amount,
       ROUND(SUM(CASE WHEN orders.order_status = 'canceled' THEN payment_value ELSE 0 END), 2) AS canceled_total,
       ROUND(AVG(CASE WHEN orders.order_status = 'canceled' THEN payment_value END), 2) AS canceled_avg,
       ROUND(100.0 * SUM(CASE WHEN orders.order_status = 'canceled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancel_rate_percentage
FROM order_payments
JOIN orders ON order_payments.order_id = orders.order_id
WHERE orders.order_status IN ('delivered', 'canceled')
GROUP BY payment_type
ORDER BY delivered_amount DESC;