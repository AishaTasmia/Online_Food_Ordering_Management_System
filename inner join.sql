USE online_food_ordering;

SELECT
    o.order_id,
    c.full_name AS customer_name,
    r.restaurant_name,
    o.order_date,
    o.total_amount,
    o.order_status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id;
    SELECT
    o.order_id,
    c.full_name AS customer_name,
    m.item_name,
    oi.quantity,
    oi.unit_price,
    oi.subtotal
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN menu_items m
    ON oi.item_id = m.item_id
ORDER BY o.order_id;
SELECT
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_sales
FROM restaurants r
INNER JOIN orders o
    ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name;
SELECT
    item_name,
    price
FROM menu_items
WHERE price = (
    SELECT MAX(price)
    FROM menu_items
);
SELECT
    o.order_id,
    c.full_name,
    o.total_amount,
    p.payment_method,
    p.payment_status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN payments p
    ON o.order_id = p.order_id;
    SELECT
    o.order_id,
    c.full_name AS customer_name,
    d.delivery_address,
    ds.full_name AS delivery_staff,
    d.delivery_status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN deliveries d
    ON o.order_id = d.order_id
LEFT JOIN delivery_staff ds
    ON d.staff_id = ds.staff_id;
    SELECT
    order_id,
    total_amount,
    order_status
FROM orders
WHERE total_amount > 45
ORDER BY total_amount DESC;
SELECT
    order_status,
    COUNT(*) AS number_of_orders
FROM orders
GROUP BY order_status;