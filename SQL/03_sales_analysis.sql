SELECT
    ROUND(SUM(i.quantity * i.unit_price * (1 - i.discount)), 2) AS completed_sales
FROM orders AS o
JOIN order_items AS i
    ON i.order_id = o.order_id
WHERE o.order_status = 'Completed';

SELECT
    strftime('%Y-%m', o.order_date) AS order_month,
    ROUND(SUM(i.quantity * i.unit_price * (1 - i.discount)), 2) AS monthly_sales
FROM orders AS o
JOIN order_items AS i
    ON i.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY strftime('%Y-%m', o.order_date)
ORDER BY order_month;