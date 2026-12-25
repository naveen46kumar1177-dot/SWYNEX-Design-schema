-- 1. Display all customers
SELECT * FROM customers ORDER BY customer_id;

-- 2. Display each order with its customer
SELECT o.order_id, c.full_name, o.order_date, o.status
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- 3. Calculate order totals
SELECT o.order_id, c.full_name,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_total
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.full_name
ORDER BY o.order_id;

-- 4. Products that have been ordered
SELECT DISTINCT p.product_id, p.product_name
FROM products AS p
JOIN order_items AS oi ON oi.product_id = p.product_id
ORDER BY p.product_id;

-- 5. Total spending by each customer
SELECT c.customer_id, c.full_name,
       COALESCE(ROUND(SUM(oi.quantity * oi.unit_price), 2), 0) AS total_spent
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;

-- 6. Order count by status
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY status;
