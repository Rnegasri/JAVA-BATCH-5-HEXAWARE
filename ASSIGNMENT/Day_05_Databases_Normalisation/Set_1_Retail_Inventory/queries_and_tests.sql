USE retail_inventory_db;

-- 4 Failing Inserts (run one by one)
INSERT INTO products VALUES ('SKU-101', 'Laptop Copy', 1, 1, 10);   -- Duplicate PK (1062)
INSERT INTO products VALUES ('SKU-999', 'Ghost Item', 999, 1, 10);  -- Missing parent FK (1452)
INSERT INTO inventory VALUES ('SKU-101', 2, -5);                    -- Negative qty CHECK (3819)
INSERT INTO suppliers (supplier_name, supplier_phone) VALUES (NULL, '9999999999'); -- NULL (1048)

-- UPDATE supplier phone (Before / After)
SELECT * FROM suppliers WHERE supplier_id = 1;
UPDATE suppliers SET supplier_phone = '9876599999' WHERE supplier_id = 1;
SELECT * FROM suppliers WHERE supplier_id = 1;

-- DELETE discontinued SKU (child first, then parent)
SELECT * FROM products WHERE sku = 'SKU-110';
DELETE FROM inventory WHERE sku = 'SKU-110';
DELETE FROM products WHERE sku = 'SKU-110';
SELECT * FROM products WHERE sku = 'SKU-110';

-- System databases & table info
SHOW DATABASES;
SELECT table_name, engine, table_rows
FROM information_schema.tables
WHERE table_schema = 'retail_inventory_db';