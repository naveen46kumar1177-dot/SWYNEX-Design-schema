-- Enable foreign-key enforcement for this connection.
PRAGMA foreign_keys = ON;

-- Check 1: foreign-key violations. Expected: no rows.
PRAGMA foreign_key_check;

-- Check 2: invalid quantities/prices. Expected: no rows.
SELECT * FROM order_items
WHERE quantity <= 0 OR unit_price < 0;

-- Check 3: orders without any line items (may be allowed by some workflows).
SELECT o.order_id
FROM orders o
LEFT JOIN order_items oi ON oi.order_id = o.order_id
WHERE oi.order_item_id IS NULL;

-- Check 4: recompute order totals for manual review.
SELECT order_id, ROUND(SUM(quantity * unit_price), 2) AS calculated_total
FROM order_items
GROUP BY order_id
ORDER BY order_id;

-- Check 5: duplicate customer email addresses. Expected: no rows.
SELECT email, COUNT(*) AS occurrences
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;
