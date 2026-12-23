START TRANSACTION;

UPDATE orders
SET order_status = 'Processing'
WHERE order_id = 1001;

SELECT * FROM orders
WHERE order_id = 1001;

ROLLBACK;