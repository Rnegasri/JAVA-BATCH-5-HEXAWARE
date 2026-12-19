USE bank_branch_db;

-- Task 3: DELETE vs TRUNCATE vs DROP on a test table
CREATE TABLE test_accounts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    label VARCHAR(30)
) ENGINE=InnoDB;

INSERT INTO test_accounts (label) VALUES ('A'), ('B'), ('C');

-- DELETE:
 supports ROLLBACK, does NOT reset AUTO_INCREMENT
START TRANSACTION;
DELETE FROM test_accounts;
ROLLBACK;
SELECT * FROM test_accounts;              -- All 3 rows come back

DELETE FROM test_accounts;
INSERT INTO test_accounts (label) VALUES ('D');
SELECT * FROM test_accounts;              -- id is 4 (not reset)

-- TRUNCATE: cannot rollback, resets AUTO_INCREMENT to 1
START TRANSACTION;
TRUNCATE TABLE test_accounts;
ROLLBACK;                                 -- No effect
INSERT INTO test_accounts (label) VALUES ('E');
SELECT * FROM test_accounts;              -- id is 1 (reset)

-- DROP: deletes table and data completely (cannot rollback)
DROP TABLE test_accounts;

-- Task 4: INSERT, UPDATE, DELETE + AND, OR, IN, BETWEEN, LIKE
INSERT INTO customers (full_name, address) VALUES ('Rohan Das', '5 Anna Nagar, Chennai');
UPDATE accounts SET balance = balance + 10000.00 WHERE account_id = 1;
DELETE FROM customers WHERE customer_id = 6;


SELECT account_number, account_type, balance, opened_date
FROM accounts
WHERE opened_date BETWEEN '2026-07-01' AND '2026-09-30'
  AND (account_type IN ('SAVINGS', 'CURRENT') OR account_type LIKE 'SAL%')
  AND balance > 50000.00;

-- Task 5: ALTER TABLE (add column, drop constraint, rename table)
ALTER TABLE accounts ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';
ALTER TABLE accounts DROP CHECK chk_bal;
RENAME TABLE relationship_managers TO rm_officers;
SHOW TABLES;
RENAME TABLE rm_officers TO relationship_managers;
DESCRIBE accounts;