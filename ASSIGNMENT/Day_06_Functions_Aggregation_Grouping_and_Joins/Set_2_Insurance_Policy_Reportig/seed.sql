USE day6_insurance_reporting;

INSERT INTO customers (customer_id, full_name, date_of_birth, city) VALUES
(1, 'Arun Karthik', '2001-05-15', 'Salem'),
(2, 'Divya Shree', '1992-08-22', 'Chennai'),
(3, 'Gokul Nath', '1980-03-10', 'Coimbatore'),
(4, 'Kavya Menon', '1968-11-30', 'Bengaluru'),
(5, 'Manoj Prabhu', '1995-01-19', 'Madurai'),
(6, 'Nandhini Raj', '1986-07-04', 'Salem');

INSERT INTO products (product_id, product_name, product_type) VALUES
(1, 'Health Shield', 'Health'),
(2, 'Term Life Secure', 'Life'),
(3, 'Auto Protect', 'Motor'),
(4, 'Home Guard', 'Property');

INSERT INTO agents (agent_id, agent_name, region) VALUES
(1, 'Ramesh V', 'South'),
(2, 'Sneha K', 'South'),
(3, 'Vikram S', 'West'),
(4, 'Priya D', 'North'),
(5, 'Ajay M', 'East'),
(6, 'Lakshmi N', 'South');

INSERT INTO policies (policy_id, policy_number, customer_id, product_id, agent_id, start_date, end_date, status) VALUES
(201, 'POL20260001', 1, 1, 1, '2026-01-05', '2027-01-05', 'Active'),
(202, 'POL20260002', 1, 3, 2, '2026-06-10', '2027-06-10', 'Active'),
(203, 'POL20260003', 2, 1, 1, '2026-01-12', '2027-01-12', 'Active'),
(204, 'POL20260004', 2, 2, 3, '2026-07-01', '2027-07-01', 'Active'),
(205, 'POL20260005', 3, 3, 4, '2026-08-15', '2027-08-15', 'Active'),
(206, 'POL20260006', 4, 4, 5, '2026-09-20', '2027-09-20', 'Active'),
(207, 'POL20260007', 5, 2, 2, '2026-10-05', '2027-10-05', 'Active'),
(208, 'POL20260008', 6, 4, 6, '2026-11-12', '2027-11-12', 'Active');

INSERT INTO premiums (policy_id, payment_date, premium_amount) VALUES
(201, '2026-01-05', 20000.00),
(202, '2026-06-10', 12000.00),
(203, '2026-01-12', 18000.00),
(204, '2026-07-01', 25000.00),
(205, '2026-08-15', 15000.00),
(206, '2026-09-20', 30000.00),
(207, '2026-10-05', 22000.00),
(208, '2026-11-12', 10000.00);


INSERT INTO claims (policy_id, claim_date, claim_amount, claim_status) VALUES
(201, '2026-05-10', 15000.00, 'Approved'),
(203, '2026-06-22', 13000.00, 'Approved'),
(205, '2026-10-02', 18000.00, 'Approved'),
(204, '2026-09-14', 10000.00, 'Approved');