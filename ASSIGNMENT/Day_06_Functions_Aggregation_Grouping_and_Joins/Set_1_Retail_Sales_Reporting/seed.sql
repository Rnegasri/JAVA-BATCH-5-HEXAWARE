USE day6_retail_sales;

-- Customers 7 and 8 have NO orders
INSERT INTO customers (customer_id, first_name, last_name, email, city, signup_date) VALUES
(1, 'Asha', 'Rao', 'asha.rao@example.com', 'Chennai', '2026-01-10'),
(2, 'Bala', 'Subramanian', 'bala.s@example.com', 'Salem', '2026-02-14'),
(3, 'Chitra', 'Menon', 'chitra.m@example.com', 'Bengaluru', '2026-03-05'),
(4, 'Deepak', 'Kumar', 'deepak.k@example.com', 'Chennai', '2026-04-12'),
(5, 'Esha', 'Nair', 'esha.n@example.com', 'Coimbatore', '2026-05-20'),
(6, 'Farhan', 'Ali', 'farhan.a@example.com', 'Bengaluru', '2026-06-01'),
(7, 'Gauri', 'Iyer', 'gauri.i@example.com', 'Salem', '2026-08-15'),
(8, 'Harish', 'Venu', 'harish.v@example.com', 'Chennai', '2026-09-22');

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'Wireless Headphones', 'Electronics', 3500.00),
(102, 'Smart Watch Pro', 'Electronics', 7500.00),
(103, 'Mechanical Keyboard', 'Accessories', 4200.00),
(104, 'USB-C Hub', 'Accessories', 1500.00),
(105, 'Laptop Backpack', 'Bags', 2200.00),
(106, 'Standing Desk Mat', 'Office', 1800.00),
(107, 'Bluetooth Speaker', 'Electronics', 2800.00);

-- Customer 1 and 2 each have 4 orders; some discount_amount values are NULL
INSERT INTO orders (order_id, customer_id, order_date, status, discount_amount) VALUES
(1001, 1, '2026-10-05', 'Completed', 200.00),
(1002, 1, '2026-10-18', 'Completed', NULL),
(1003, 1, '2026-11-02', 'Completed', 150.00),
(1004, 1, '2026-11-20', 'Completed', NULL),
(1005, 2, '2026-10-10', 'Completed', 300.00),
(1006, 2, '2026-10-25', 'Completed', NULL),
(1007, 2, '2026-11-10', 'Completed', 100.00),
(1008, 2, '2026-12-01', 'Pending', NULL),
(1009, 3, '2026-10-18', 'Completed', 500.00),
(1010, 3, '2026-11-15', 'Completed', NULL),
(1011, 4, '2026-11-05', 'Pending', NULL),
(1012, 5, '2026-11-25', 'Completed', 250.00),
(1013, 6, '2026-12-05', 'Completed', NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1001, 102, 1, 7500.00),
(1001, 104, 2, 1500.00),
(1002, 101, 2, 3500.00),
(1003, 103, 1, 4200.00),
(1004, 105, 2, 2200.00),
(1005, 102, 2, 7500.00),
(1006, 107, 2, 2800.00),
(1007, 103, 1, 4200.00),
(1008, 106, 2, 1800.00),
(1009, 102, 2, 7500.00),
(1009, 101, 1, 3500.00),
(1010, 105, 1, 2200.00),
(1011, 104, 3, 1500.00),
(1012, 107, 1, 2800.00),
(1013, 101, 2, 3500.00);

-- Orders 1008 and 1011 have NO payment rows
INSERT INTO payments (order_id, payment_date, amount_paid, payment_mode) VALUES
(1001, '2026-10-05', 10300.00, 'UPI'),
(1002, '2026-10-18', 7000.00, 'Card'),
(1003, '2026-11-02', 4050.00, 'UPI'),
(1004, '2026-11-20', 4400.00, 'NetBanking'),
(1005, '2026-10-10', 14700.00, 'Card'),
(1006, '2026-10-25', 5600.00, 'UPI'),
(1007, '2026-11-10', 4100.00, 'UPI'),
(1009, '2026-10-18', 18000.00, 'Card'),
(1010, '2026-11-15', 2200.00, 'UPI'),
(1012, '2026-11-25', 2550.00, 'Card'),
(1013, '2026-12-05', 7000.00, 'UPI');