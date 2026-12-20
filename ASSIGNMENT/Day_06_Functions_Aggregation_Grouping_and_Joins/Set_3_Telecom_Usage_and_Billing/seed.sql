USE day6_telecom_billing;

INSERT INTO plans (plan_id, plan_name, monthly_rental, data_limit_mb) VALUES
(1, 'Basic 299', 299.00, 1500),
(2, 'Smart 499', 499.00, 3000),
(3, 'Unlimited 799', 799.00, 6000);

INSERT INTO subscribers (subscriber_id, subscriber_name, circle, plan_id, activation_date) VALUES
(1, 'Arvind S', 'TN', 1, '2026-01-10'),
(2, 'Bhavani R', 'TN', 2, '2026-02-05'),
(3, 'Charan K', 'KA', 3, '2026-02-20'),
(4, 'Deepa M', 'KA', 2, '2026-03-11'),
(5, 'Ezhil V', 'TN', 3, '2026-04-02'),
(6, 'Fathima N', 'KL', 1, '2026-04-18'),
(7, 'Ganesh P', 'KL', 2, '2026-05-07'),
(8, 'Hema L', 'TN', 2, '2026-06-01'),
(9, 'Indra B', 'KA', 1, '2026-07-15'),
(10, 'Jagan T', 'KL', 3, '2026-08-22'),
(11, 'Keerthi S', 'TN', 1, '2026-09-10'),
(12, 'Lokesh D', 'KA', 2, '2026-10-05');

-- Subscribers 11 and 12 intentionally have NO call_records (missing usage)
INSERT INTO call_records (subscriber_id, call_date, duration_minutes, data_used_mb) VALUES
(1, '2026-11-05', 120, 1800),
(2, '2026-11-06', 210, 3400),
(3, '2026-11-07', 350, 5200),
(4, '2026-11-08', 180, 2900),
(5, '2026-11-09', 410, 6800),
(6, '2026-11-10', 95, 1100),
(7, '2026-11-11', 260, 3100),
(8, '2026-11-12', 175, 2500),
(9, '2026-11-13', 140, 1650),
(10, '2026-11-14', 390, 5900);

INSERT INTO invoices (invoice_id, subscriber_id, billing_month, due_date, amount_due, payment_status) VALUES
(1, 1, '2026-10-01', '2026-10-20', 299.00, 'Paid'),
(2, 2, '2026-10-01', '2026-11-15', 549.00, 'Unpaid'),
(3, 3, '2026-10-01', '2026-10-20', 799.00, 'Paid'),
(4, 4, '2026-10-01', '2026-11-25', 499.00, 'Unpaid'),
(5, 5, '2026-11-01', '2026-11-20', 899.00, 'Paid'),
(6, 6, '2026-11-01', '2026-11-30', 299.00, 'Unpaid'),
(7, 7, '2026-11-01', '2026-11-20', 499.00, 'Paid'),
(8, 8, '2026-11-01', '2026-11-20', 499.00, 'Paid'),
(9, 9, '2026-11-01', '2026-12-10', 349.00, 'Paid'),
(10, 10, '2026-11-01', '2026-12-10', 799.00, 'Paid'),
(11, 11, '2026-11-01', '2026-12-15', 299.00, 'Paid'),
(12, 12, '2026-11-01', '2026-12-15', 499.00, 'Paid');