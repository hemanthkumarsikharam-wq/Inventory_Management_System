
-- =====================================================
-- INVENTORY MANAGEMENT SYSTEM
-- MySQL 8.0 | VS Code + SQLTools
-- =====================================================

-- 1. CREATE DATABASE
DROP DATABASE IF EXISTS inventory_db;
CREATE DATABASE inventory_db;
USE inventory_db;

-- =====================================================
-- 2. CREATE TABLES
-- =====================================================

CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);

CREATE TABLE Supplier (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

CREATE TABLE Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    job_role VARCHAR(50),
    phone VARCHAR(15),
    salary DECIMAL(10,2) CHECK (salary >= 0)
);

CREATE TABLE Warehouse (
    warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL,
    location VARCHAR(255)
);

CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    reorder_level INT DEFAULT 5 CHECK (reorder_level >= 0),
    FOREIGN KEY (category_id) REFERENCES Category(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);

CREATE TABLE Stock (
    stock_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    UNIQUE (product_id, warehouse_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id)
);

CREATE TABLE Purchase (
    purchase_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_id INT NOT NULL,
    employee_id INT NOT NULL,
    purchase_date DATE NOT NULL,
    total_amount DECIMAL(12,2) DEFAULT 0,
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

CREATE TABLE Purchase_Item (
    purchase_item_id INT AUTO_INCREMENT PRIMARY KEY,
    purchase_id INT NOT NULL,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_cost DECIMAL(10,2) NOT NULL CHECK (unit_cost >= 0),
    FOREIGN KEY (purchase_id) REFERENCES Purchase(purchase_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id)
);

CREATE TABLE Sale (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    sale_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12,2) DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

CREATE TABLE Sale_Item (
    sale_item_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (sale_id) REFERENCES Sale(sale_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id)
);

-- =====================================================
-- 3. INSERT SAMPLE DATA
-- =====================================================

INSERT INTO Category (category_name, description) VALUES
('Electronics', 'Electronic products'),
('Accessories', 'Computer accessories'),
('Furniture', 'Office furniture'),
('Stationery', 'Office stationery');

INSERT INTO Supplier
(supplier_name, phone, email, address) VALUES
('ABC Suppliers', '9876543210', 'abc@example.com', 'Hyderabad'),
('XYZ Traders', '9876543211', 'xyz@example.com', 'Bangalore'),
('Global Distributors', '9876543212', 'global@example.com', 'Chennai');

INSERT INTO Customer
(customer_name, phone, email, address) VALUES
('Rahul', '9000000001', 'rahul@example.com', 'Hyderabad'),
('Priya', '9000000002', 'priya@example.com', 'Secunderabad'),
('Arjun', '9000000003', 'arjun@example.com', 'Warangal');

INSERT INTO Employee
(employee_name, job_role, phone, salary) VALUES
('Kiran', 'Manager', '9111111111', 35000),
('Ravi', 'Sales Executive', '9111111112', 25000),
('Anil', 'Store Keeper', '9111111113', 22000);

INSERT INTO Warehouse (warehouse_name, location) VALUES
('Main Warehouse', 'Hyderabad'),
('Branch Warehouse', 'Secunderabad');

INSERT INTO Product
(product_name, category_id, supplier_id, price, reorder_level) VALUES
('Laptop', 1, 1, 45000, 5),
('Keyboard', 2, 2, 800, 10),
('Mouse', 2, 2, 500, 10),
('Office Chair', 3, 3, 3500, 5),
('Notebook', 4, 1, 60, 20),
('Monitor', 1, 3, 12000, 5);

INSERT INTO Stock
(product_id, warehouse_id, quantity) VALUES
(1, 1, 20),
(2, 1, 50),
(3, 1, 60),
(4, 1, 15),
(5, 1, 100),
(6, 1, 10),
(1, 2, 5),
(2, 2, 10),
(3, 2, 15);

-- =====================================================
-- 4. INSERT PURCHASE RECORDS
-- =====================================================

INSERT INTO Purchase
(supplier_id, employee_id, purchase_date, total_amount)
VALUES
(1, 1, '2026-12-01', 90000),
(2, 3, '2026-12-02', 40000);

INSERT INTO Purchase_Item
(purchase_id, product_id, warehouse_id, quantity, unit_cost)
VALUES
(1, 1, 1, 2, 45000),
(2, 6, 1, 2, 20000);

-- =====================================================
-- 5. UPDATE PURCHASE STOCK
-- =====================================================

UPDATE Stock
SET quantity = quantity + 2
WHERE product_id = 1 AND warehouse_id = 1;

UPDATE Stock
SET quantity = quantity + 2
WHERE product_id = 6 AND warehouse_id = 1;

-- =====================================================
-- 6. CRUD OPERATIONS
-- =====================================================

-- CREATE / INSERT
INSERT INTO Product
(product_name, category_id, supplier_id, price, reorder_level)
VALUES ('Webcam', 2, 2, 1500, 5);

-- READ / SELECT
SELECT * FROM Product;

-- UPDATE
UPDATE Product
SET price = 1600
WHERE product_name = 'Webcam';

-- DELETE
DELETE FROM Product
WHERE product_name = 'Webcam';

-- =====================================================
-- 7. BASIC SELECT QUERIES
-- =====================================================

SELECT * FROM Product;

SELECT product_name, price
FROM Product;

SELECT * FROM Product
WHERE price > 1000;

SELECT * FROM Product
ORDER BY price DESC;

SELECT * FROM Product
WHERE product_name LIKE '%Lap%';

-- =====================================================
-- 8. JOIN QUERIES
-- =====================================================

-- Products with category and supplier
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    s.supplier_name,
    p.price
FROM Product p
JOIN Category c ON p.category_id = c.category_id
JOIN Supplier s ON p.supplier_id = s.supplier_id;

-- Current stock with product and warehouse
SELECT
    p.product_name,
    w.warehouse_name,
    st.quantity
FROM Stock st
JOIN Product p ON st.product_id = p.product_id
JOIN Warehouse w ON st.warehouse_id = w.warehouse_id;

-- Purchase details
SELECT
    pu.purchase_id,
    su.supplier_name,
    p.product_name,
    pi.quantity,
    pi.unit_cost
FROM Purchase pu
JOIN Supplier su ON pu.supplier_id = su.supplier_id
JOIN Purchase_Item pi ON pu.purchase_id = pi.purchase_id
JOIN Product p ON pi.product_id = p.product_id;

-- =====================================================
-- 9. SUBQUERIES
-- =====================================================

-- Products costing more than average price
SELECT product_name, price
FROM Product
WHERE price > (SELECT AVG(price) FROM Product);

-- Most expensive product
SELECT product_name, price
FROM Product
WHERE price = (SELECT MAX(price) FROM Product);

-- Products with stock below reorder level
SELECT product_name
FROM Product
WHERE product_id IN (
    SELECT product_id
    FROM Stock
    GROUP BY product_id
    HAVING SUM(quantity) < (
        SELECT MAX(reorder_level)
        FROM Product
        WHERE Product.product_id = Stock.product_id
    )
);

-- =====================================================
-- 10. AGGREGATE FUNCTIONS
-- =====================================================

SELECT COUNT(*) AS total_products
FROM Product;

SELECT SUM(quantity) AS total_stock
FROM Stock;

SELECT AVG(price) AS average_price
FROM Product;

SELECT MAX(price) AS highest_price
FROM Product;

SELECT MIN(price) AS lowest_price
FROM Product;

SELECT
    c.category_name,
    COUNT(p.product_id) AS product_count
FROM Category c
LEFT JOIN Product p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

-- =====================================================
-- 11. INDEXES
-- =====================================================

CREATE INDEX idx_product_name
ON Product(product_name);

CREATE INDEX idx_product_price
ON Product(price);

CREATE INDEX idx_purchase_date
ON Purchase(purchase_date);

CREATE INDEX idx_sale_date
ON Sale(sale_date);

-- =====================================================
-- 12. SAFE SALES TRANSACTION PROCEDURE
-- Checks stock before selling and rolls back on failure.
-- =====================================================

DELIMITER //

CREATE PROCEDURE MakeSale(
    IN p_customer_id INT,
    IN p_employee_id INT,
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_stock INT DEFAULT NULL;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_sale_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    SELECT quantity
    INTO v_stock
    FROM Stock
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id
    FOR UPDATE;

    IF v_stock IS NULL OR v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    END IF;

    SELECT price
    INTO v_price
    FROM Product
    WHERE product_id = p_product_id;

    INSERT INTO Sale (customer_id, employee_id)
    VALUES (p_customer_id, p_employee_id);

    SET v_sale_id = LAST_INSERT_ID();

    INSERT INTO Sale_Item
    (sale_id, product_id, warehouse_id, quantity, unit_price)
    VALUES
    (v_sale_id, p_product_id, p_warehouse_id, p_quantity, v_price);

    UPDATE Stock
    SET quantity = quantity - p_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    UPDATE Sale
    SET total_amount = p_quantity * v_price
    WHERE sale_id = v_sale_id;

    COMMIT;

    SELECT v_sale_id AS sale_id,
           p_quantity * v_price AS total_amount,
           'Sale completed successfully' AS message;
END //

DELIMITER ;

-- Example: sell 2 keyboards from warehouse 1
CALL MakeSale(1, 2, 2, 1, 2);

-- =====================================================
-- 13. INVENTORY REPORTS
-- =====================================================

-- Complete stock report
SELECT
    p.product_name,
    w.warehouse_name,
    st.quantity,
    p.reorder_level
FROM Stock st
JOIN Product p ON st.product_id = p.product_id
JOIN Warehouse w ON st.warehouse_id = w.warehouse_id
ORDER BY p.product_name;

-- Low stock report
SELECT
    p.product_name,
    SUM(st.quantity) AS available_stock,
    p.reorder_level
FROM Product p
JOIN Stock st ON p.product_id = st.product_id
GROUP BY p.product_id, p.product_name, p.reorder_level
HAVING SUM(st.quantity) < p.reorder_level;

-- Total purchase amount
SELECT SUM(total_amount) AS total_purchases
FROM Purchase;

-- Total sales amount
SELECT SUM(total_amount) AS total_sales
FROM Sale;

-- Sales report
SELECT
    sa.sale_id,
    c.customer_name,
    e.employee_name,
    sa.sale_date,
    sa.total_amount
FROM Sale sa
JOIN Customer c ON sa.customer_id = c.customer_id
JOIN Employee e ON sa.employee_id = e.employee_id;

-- Product-wise sales report
SELECT
    p.product_name,
    SUM(si.quantity) AS quantity_sold,
    SUM(si.quantity * si.unit_price) AS sales_amount
FROM Sale_Item si
JOIN Product p ON si.product_id = p.product_id
GROUP BY p.product_id, p.product_name;

-- =====================================================
-- 14. FINAL DATABASE CHECKS
-- =====================================================

SHOW TABLES;

SELECT * FROM Category;
SELECT * FROM Supplier;
SELECT * FROM Customer;
SELECT * FROM Employee;
SELECT * FROM Warehouse;
SELECT * FROM Product;
SELECT * FROM Stock;
SELECT * FROM Purchase;
SELECT * FROM Purchase_Item;
SELECT * FROM Sale;
SELECT * FROM Sale_Item;

-- PROJECT COMPLETED
