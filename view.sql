CREATE OR REPLACE VIEW order_summary AS
SELECT
    o.order_id,
    c.full_name AS customer_name,
    r.restaurant_name,
    o.order_date,
    o.total_amount,
    o.order_status
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id;
   SELECT * FROM order_summary; 