USE online_food_ordering;

SHOW TABLES;
SELECT
    TABLE_NAME,
    ENGINE
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'online_food_ordering'
  AND TABLE_TYPE = 'BASE TABLE';
  SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'online_food_ordering'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME;
USE online_food_ordering;

DESCRIBE customers;
DESCRIBE restaurants;
DESCRIBE categories;
DESCRIBE menu_items;
DESCRIBE orders;
DESCRIBE order_items;
DESCRIBE payments;
DESCRIBE delivery_staff;
DESCRIBE deliveries;