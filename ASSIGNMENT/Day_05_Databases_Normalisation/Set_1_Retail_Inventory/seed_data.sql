USE retail_inventory_db;

INSERT INTO categories (category_name) VALUES
('Electronics'), ('Accessories'), ('Beverages'), ('Snacks'), ('Dairy'),
('Bakery'), ('Frozen'), ('Household'), ('Staples'), ('Stationery');

INSERT INTO suppliers (supplier_name, supplier_phone) VALUES
('ABC Traders', '9876543210'), ('XYZ Traders', '9876543211'),
('FreshSource', '9840111003'), ('Deccan Foods', '9840111004'),
('Nilgiri Dairy', '9840111005'), ('Metro Bakers', '9840111006'),
('ChillPack', '9840111007'), ('HomeClean', '9840111008'),
('GrainHub', '9840111009'), ('Apex Mart', '9840111010');

INSERT INTO warehouses (warehouse_name) VALUES
('Chennai'), ('Salem'), ('Coimbatore'), ('Madurai'), ('Bengaluru'),
('Hyderabad'), ('Kochi'), ('Trichy'), ('Vellore'), ('Erode');

INSERT INTO products VALUES
('SKU-101', 'Laptop', 1, 1, 10),
('SKU-102', 'Mouse', 2, 1, 20),
('SKU-103', 'Keyboard', 2, 2, 15),
('SKU-104', 'Coffee 250g', 3, 3, 20),
('SKU-105', 'Chips 150g', 4, 4, 30),
('SKU-106', 'Milk 1L', 5, 5, 25),
('SKU-107', 'Bread', 6, 6, 15),
('SKU-108', 'Frozen Peas', 7, 7, 12),
('SKU-109', 'Dishwash', 8, 8, 15),
('SKU-110', 'Notebook', 10, 10, 25);

INSERT INTO inventory VALUES
('SKU-101', 1, 50), ('SKU-102', 1, 100), ('SKU-103', 2, 80),
('SKU-104', 3, 120), ('SKU-105', 4, 85), ('SKU-106', 5, 60),
('SKU-107', 6, 40), ('SKU-108', 7, 75), ('SKU-109', 8, 90),
('SKU-110', 10, 0);