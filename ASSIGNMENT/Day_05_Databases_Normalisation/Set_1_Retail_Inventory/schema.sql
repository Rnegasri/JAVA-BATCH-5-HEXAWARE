CREATE DATABASE IF NOT EXISTS retail_inventory_db;
USE retail_inventory_db;

CREATE TABLE categories (
    category_id   INT AUTO_INCREMENT,
    category_name VARCHAR(60) NOT NULL,
    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uq_category_name UNIQUE (category_name)
) ENGINE=InnoDB;

CREATE TABLE suppliers (
    supplier_id    INT AUTO_INCREMENT,
    supplier_name  VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(20) NOT NULL,
    CONSTRAINT pk_suppliers PRIMARY KEY (supplier_id),
    CONSTRAINT uq_supplier_name UNIQUE (supplier_name)
) ENGINE=InnoDB;

CREATE TABLE warehouses (
    warehouse_id   INT AUTO_INCREMENT,
    warehouse_name VARCHAR(80) NOT NULL,
    CONSTRAINT pk_warehouses PRIMARY KEY (warehouse_id),
    CONSTRAINT uq_warehouse_name UNIQUE (warehouse_name)
) ENGINE=InnoDB;

CREATE TABLE products (
    sku           VARCHAR(20),
    product_name  VARCHAR(100) NOT NULL,
    category_id   INT NOT NULL,
    supplier_id   INT NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10,
    CONSTRAINT pk_products PRIMARY KEY (sku),
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_products_supplier
        FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inventory (
    sku          VARCHAR(20),
    warehouse_id INT,
    quantity     INT NOT NULL DEFAULT 0,
    CONSTRAINT pk_inventory PRIMARY KEY (sku, warehouse_id),
    CONSTRAINT chk_quantity_nonneg CHECK (quantity >= 0),
    CONSTRAINT fk_inventory_product
        FOREIGN KEY (sku) REFERENCES products(sku)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_inventory_warehouse
        FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
