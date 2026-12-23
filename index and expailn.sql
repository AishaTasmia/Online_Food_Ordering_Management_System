CREATE INDEX idx_orders_order_date
ON orders(order_date);
EXPLAIN
SELECT *
FROM orders
WHERE order_date >= '2026-01-01';