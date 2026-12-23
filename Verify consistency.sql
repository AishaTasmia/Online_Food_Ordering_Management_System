SELECT
    o.order_id,
    o.total_amount,
    SUM(oi.subtotal) AS calculated_total
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(oi.subtotal);
SELECT o.order_id
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;
SELECT o.order_id
FROM orders o
LEFT JOIN deliveries d
    ON o.order_id = d.order_id
WHERE d.delivery_id IS NULL;
