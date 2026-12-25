PRAGMA foreign_keys = ON;

INSERT INTO customers (customer_id, full_name, email, phone) VALUES
(1, 'Arun Kumar', 'arun@example.com', '9000000001'),
(2, 'Meena Raj', 'meena@example.com', '9000000002'),
(3, 'Kavin S', 'kavin@example.com', '9000000003');

INSERT INTO products (product_id, product_name, unit_price, stock_qty) VALUES
(101, 'Wireless Mouse', 499.00, 40),
(102, 'USB Keyboard', 799.00, 25),
(103, 'Laptop Stand', 999.00, 15),
(104, 'USB-C Cable', 199.00, 100);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1001, 1, '2026-12-20 10:30:00', 'CONFIRMED'),
(1002, 2, '2026-12-21 14:15:00', 'SHIPPED'),
(1003, 1, '2026-12-22 09:00:00', 'PENDING');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1001, 101, 2, 499.00),
(2, 1001, 104, 1, 199.00),
(3, 1002, 102, 1, 799.00),
(4, 1002, 103, 1, 999.00),
(5, 1003, 104, 3, 199.00);
