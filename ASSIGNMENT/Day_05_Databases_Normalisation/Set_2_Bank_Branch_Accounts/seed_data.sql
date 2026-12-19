USE bank_branch_db;

INSERT INTO branches (branch_name, city) VALUES
('Salem Main', 'Salem'),
('Chennai T Nagar', 'Chennai'),
('Coimbatore RS Puram', 'Coimbatore');

INSERT INTO relationship_managers (rm_name, branch_id) VALUES
('Karthik Raman', 1),
('Divya Sundaram', 2),
('Arjun Nair', 3);

INSERT INTO customers (full_name, address) VALUES
('Ananya Krishnan', '12 Five Roads, Salem'),
('Vikram Raj', '45 Pondy Bazaar, Chennai'),
('Priya Menon', '88 DB Road, Coimbatore'),
('Suresh Babu', '21 Fairlands, Salem'),
('Meera Iyer', '19 Adyar Rd, Chennai');

INSERT INTO accounts (account_number, customer_id, rm_id, account_type, balance, opened_date) VALUES
('001045670001', 1, 1, 'SAVINGS', 85000.00, '2026-07-15'),
('001045670002', 2, 2, 'CURRENT', 250000.00, '2026-08-10'),
('001045670003', 3, 3, 'SAVINGS', 15000.00, '2026-09-05'),
('001045670004', 4, 1, 'FD', 500000.00, '2026-04-20'),
('001045670005', 5, 2, 'SALARY', 92000.00, '2026-09-22');