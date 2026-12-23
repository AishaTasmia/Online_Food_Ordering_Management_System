INSERT INTO customers
(customer_id, full_name, email, phone)
VALUES
(1, 'Rahim Ahmed', 'rahim@gmail.com', '01710000001'),
(2, 'Karim Hasan', 'karim@gmail.com', '01710000002'),
(3, 'Nusrat Jahan', 'nusrat@gmail.com', '01710000003');
INSERT INTO restaurants
(restaurant_id, restaurant_name, address, phone, status)
VALUES
(1, 'Dhaka Food House', 'Nanjing, China', '02510000001', 'Active'),
(2, 'Spicy Kitchen', 'Nanjing, China', '02510000002', 'Active');
INSERT INTO categories
(category_id, category_name, description)
VALUES
(1, 'Fast Food', 'Burgers and fast food'),
(2, 'Rice Meals', 'Rice-based dishes'),
(3, 'Drinks', 'Cold and hot beverages'),
(4, 'Desserts', 'Sweet food items');
INSERT INTO menu_items
(item_id, restaurant_id, category_id, item_name, description, price, availability)
VALUES
(1, 1, 1, 'Chicken Burger', 'Classic chicken burger', 20.00, 1),
(2, 1, 2, 'Chicken Fried Rice', 'Fried rice with chicken', 25.00, 1),
(3, 1, 3, 'Orange Juice', 'Fresh orange juice', 20.00, 1),
(4, 2, 2, 'Beef Rice Bowl', 'Rice with beef curry', 30.00, 1),
(5, 2, 1, 'French Fries', 'Crispy potato fries', 20.00, 1),
(6, 2, 4, 'Chocolate Cake', 'Chocolate dessert', 15.00, 1);
INSERT INTO delivery_staff
(staff_id, full_name, phone, availability)
VALUES
(1, 'Abdul Karim', '01810000001', 'Available'),
(2, 'Mohammad Ali', '01810000002', 'Available');
INSERT INTO orders
(order_id, customer_id, restaurant_id, total_amount, order_status)
VALUES
(1001, 1, 1, 65.00, 'Delivered'),
(1002, 2, 2, 50.00, 'Delivered'),
(1003, 3, 1, 40.00, 'Processing');
INSERT INTO order_items
(order_item_id, order_id, item_id, quantity, unit_price, subtotal)
VALUES
(1, 1001, 1, 2, 20.00, 40.00),
(2, 1001, 2, 1, 25.00, 25.00),
(3, 1002, 4, 1, 30.00, 30.00),
(4, 1002, 5, 1, 20.00, 20.00),
(5, 1003, 3, 2, 20.00, 40.00);
INSERT INTO payments
(payment_id, order_id, payment_method, payment_amount, payment_status, payment_date)
VALUES
(1, 1001, 'Cash', 65.00, 'Paid', NOW()),
(2, 1002, 'Card', 50.00, 'Paid', NOW()),
(3, 1003, 'Cash', 40.00, 'Pending', NULL);
INSERT INTO deliveries
(delivery_id, order_id, staff_id, delivery_address, delivery_status, delivery_date)
VALUES
(1, 1001, 1, 'Nanjing University Area', 'Delivered', NOW()),
(2, 1002, 2, 'Pukou District, Nanjing', 'Delivered', NOW()),
(3, 1003, 1, 'Nanjing City Center', 'Assigned', NULL);
SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'restaurants', COUNT(*) FROM restaurants
UNION ALL
SELECT 'categories', COUNT(*) FROM categories
UNION ALL
SELECT 'menu_items', COUNT(*) FROM menu_items
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'delivery_staff', COUNT(*) FROM delivery_staff
UNION ALL
SELECT 'deliveries', COUNT(*) FROM deliveries;