-- Nexora Fold Analytics: initial data quality checks
-- Run from the project folder with: sqlite3 nexora.db ".read SQL/02_data_validation.sql"

.headers on
.mode column

-- Confirm the imported row counts.
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'stores', COUNT(*) FROM stores
UNION ALL SELECT 'marketing_campaigns', COUNT(*) FROM marketing_campaigns
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;

-- Check required relationships for missing referenced records.
SELECT 'orders -> customers' AS relationship, COUNT(*) AS orphan_rows
FROM orders o LEFT JOIN customers c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL
UNION ALL
SELECT 'orders -> stores (nonblank IDs)', COUNT(*)
FROM orders o LEFT JOIN stores s ON s.store_id = o.store_id
WHERE TRIM(CAST(o.store_id AS TEXT)) <> '' AND s.store_id IS NULL
UNION ALL
SELECT 'orders -> campaigns', COUNT(*)
FROM orders o LEFT JOIN marketing_campaigns m ON m.campaign_id = o.campaign_id
WHERE o.campaign_id IS NOT NULL AND m.campaign_id IS NULL
UNION ALL
SELECT 'order_items -> orders', COUNT(*)
FROM order_items i LEFT JOIN orders o ON o.order_id = i.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'order_items -> products', COUNT(*)
FROM order_items i LEFT JOIN products p ON p.product_id = i.product_id
WHERE p.product_id IS NULL;

-- Blank store IDs are expected for online orders. This checks the pattern.
SELECT order_channel,
       SUM(CASE WHEN store_id IS NULL OR TRIM(CAST(store_id AS TEXT)) = '' THEN 1 ELSE 0 END) AS blank_store_ids,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_channel
ORDER BY order_channel;

-- Review order statuses before defining recognized revenue.
SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- Revenue by status. Discount is stored as a decimal fraction.
SELECT o.order_status,
       ROUND(SUM(i.quantity * i.unit_price * (1 - i.discount)), 2) AS line_revenue
FROM orders o
JOIN order_items i ON i.order_id = o.order_id
GROUP BY o.order_status
ORDER BY o.order_status;
