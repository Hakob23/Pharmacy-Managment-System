-- ============================================
-- PHARMACY MANAGEMENT SYSTEM - ADVANCED FEATURES
-- ============================================
-- This file contains Indexes, Functions, and Views

USE pharmacy_db;

-- ============================================
-- SECTION 1: INDEXES
-- Speed up searches on frequently queried columns
-- ============================================

-- Index on medicine name for faster searches
CREATE INDEX idx_medicine_name ON Medicines(medicine_name);

-- Index on medicine category for filtering
CREATE INDEX idx_medicine_category ON Medicines(category);

-- Index on medicine expiry date for expiry checks
CREATE INDEX idx_medicine_expiry ON Medicines(expiry_date);

-- Index on customer name for faster lookups
CREATE INDEX idx_customer_name ON Customers(last_name, first_name);

-- Index on customer email for login/search
CREATE INDEX idx_customer_email ON Customers(email);

-- Index on sale date for date-range queries
CREATE INDEX idx_sale_date ON Sales(sale_date);

-- Index on prescription date
CREATE INDEX idx_prescription_date ON Prescriptions(prescription_date);

-- Index on doctor name for prescription searches
CREATE INDEX idx_doctor_name ON Prescriptions(doctor_name);

-- Index on employee role for filtering
CREATE INDEX idx_employee_role ON Employees(role);

-- Composite index for sale items (frequently joined)
CREATE INDEX idx_sale_items_sale ON Sale_Items(sale_id, medicine_id);

-- Show all indexes created
SELECT 
    TABLE_NAME,
    INDEX_NAME,
    COLUMN_NAME,
    SEQ_IN_INDEX
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'pharmacy_db'
AND INDEX_NAME != 'PRIMARY'
ORDER BY TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;


-- ============================================
-- SECTION 2: FUNCTIONS
-- Reusable database functions for common operations
-- ============================================

-- Drop functions if they exist
DROP FUNCTION IF EXISTS calculate_total_bill;
DROP FUNCTION IF EXISTS check_stock_availability;
DROP FUNCTION IF EXISTS get_days_until_expiry;
DROP FUNCTION IF EXISTS calculate_discount;
DROP FUNCTION IF EXISTS get_customer_total_spent;

DELIMITER //

-- ============================================
-- FUNCTION 1: Calculate Total Bill
-- Calculates the total bill amount with tax
-- ============================================
CREATE FUNCTION calculate_total_bill(
    subtotal DECIMAL(10,2),
    tax_rate DECIMAL(5,2),
    discount DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE tax_amount DECIMAL(10,2);
    DECLARE total DECIMAL(10,2);
    
    SET tax_amount = subtotal * (tax_rate / 100);
    SET total = subtotal + tax_amount - discount;
    
    IF total < 0 THEN
        SET total = 0;
    END IF;
    
    RETURN total;
END //

-- ============================================
-- FUNCTION 2: Check Stock Availability
-- Returns TRUE if requested quantity is available
-- ============================================
CREATE FUNCTION check_stock_availability(
    p_medicine_id INT,
    p_requested_quantity INT
)
RETURNS BOOLEAN
READS SQL DATA
BEGIN
    DECLARE available_stock INT;
    
    SELECT stock_quantity INTO available_stock
    FROM Medicines
    WHERE medicine_id = p_medicine_id;
    
    IF available_stock IS NULL THEN
        RETURN FALSE;
    END IF;
    
    RETURN available_stock >= p_requested_quantity;
END //

-- ============================================
-- FUNCTION 3: Get Days Until Expiry
-- Returns number of days until medicine expires
-- Returns negative if already expired
-- ============================================
CREATE FUNCTION get_days_until_expiry(
    p_medicine_id INT
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE exp_date DATE;
    DECLARE days_left INT;
    
    SELECT expiry_date INTO exp_date
    FROM Medicines
    WHERE medicine_id = p_medicine_id;
    
    IF exp_date IS NULL THEN
        RETURN NULL;
    END IF;
    
    SET days_left = DATEDIFF(exp_date, CURDATE());
    
    RETURN days_left;
END //

-- ============================================
-- FUNCTION 4: Calculate Discount
-- Calculates discount based on purchase amount
-- ============================================
CREATE FUNCTION calculate_discount(
    purchase_amount DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE discount DECIMAL(10,2);
    
    -- Discount tiers based on purchase amount
    IF purchase_amount >= 200 THEN
        SET discount = purchase_amount * 0.15;  -- 15% for $200+
    ELSEIF purchase_amount >= 100 THEN
        SET discount = purchase_amount * 0.10;  -- 10% for $100+
    ELSEIF purchase_amount >= 50 THEN
        SET discount = purchase_amount * 0.05;  -- 5% for $50+
    ELSE
        SET discount = 0;
    END IF;
    
    RETURN ROUND(discount, 2);
END //

-- ============================================
-- FUNCTION 5: Get Customer Total Spent
-- Returns total amount spent by a customer
-- ============================================
CREATE FUNCTION get_customer_total_spent(
    p_customer_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE total_spent DECIMAL(10,2);
    
    SELECT COALESCE(SUM(total_amount), 0) INTO total_spent
    FROM Sales
    WHERE customer_id = p_customer_id
    AND payment_status = 'Paid';
    
    RETURN total_spent;
END //

DELIMITER ;

-- Test the functions
SELECT 'Testing Functions:' AS '';
SELECT calculate_total_bill(100.00, 8.00, 5.00) AS 'Bill for $100 with 8% tax and $5 discount';
SELECT check_stock_availability(1, 50) AS 'Is 50 units of medicine #1 available?';
SELECT get_days_until_expiry(1) AS 'Days until medicine #1 expires';
SELECT calculate_discount(150.00) AS 'Discount for $150 purchase';
SELECT get_customer_total_spent(1) AS 'Total spent by customer #1';


-- ============================================
-- SECTION 3: VIEWS
-- Virtual tables for common reports
-- ============================================

-- Drop views if they exist
DROP VIEW IF EXISTS vw_sales_summary;
DROP VIEW IF EXISTS vw_inventory_report;
DROP VIEW IF EXISTS vw_low_stock_alert;
DROP VIEW IF EXISTS vw_expiring_medicines;
DROP VIEW IF EXISTS vw_customer_purchase_history;
DROP VIEW IF EXISTS vw_daily_sales_report;
DROP VIEW IF EXISTS vw_supplier_medicines;

-- ============================================
-- VIEW 1: Sales Summary
-- Comprehensive sales overview
-- ============================================
CREATE VIEW vw_sales_summary AS
SELECT 
    s.sale_id,
    s.sale_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    COUNT(si.sale_item_id) AS items_count,
    s.subtotal,
    s.tax_amount,
    s.discount_amount,
    s.total_amount,
    s.payment_method,
    s.payment_status
FROM Sales s
LEFT JOIN Customers c ON s.customer_id = c.customer_id
INNER JOIN Employees e ON s.employee_id = e.employee_id
LEFT JOIN Sale_Items si ON s.sale_id = si.sale_id
GROUP BY s.sale_id, s.sale_date, c.first_name, c.last_name, 
         e.first_name, e.last_name, s.subtotal, s.tax_amount, 
         s.discount_amount, s.total_amount, s.payment_method, s.payment_status;

-- ============================================
-- VIEW 2: Inventory Report
-- Current stock status of all medicines
-- ============================================
CREATE VIEW vw_inventory_report AS
SELECT 
    m.medicine_id,
    m.medicine_name,
    m.generic_name,
    m.category,
    m.dosage,
    m.unit_price,
    m.stock_quantity,
    m.minimum_stock_level,
    m.expiry_date,
    DATEDIFF(m.expiry_date, CURDATE()) AS days_until_expiry,
    (m.stock_quantity * m.unit_price) AS stock_value,
    CASE 
        WHEN m.stock_quantity = 0 THEN 'OUT OF STOCK'
        WHEN m.stock_quantity < m.minimum_stock_level THEN 'LOW STOCK'
        ELSE 'IN STOCK'
    END AS stock_status,
    CASE 
        WHEN DATEDIFF(m.expiry_date, CURDATE()) < 0 THEN 'EXPIRED'
        WHEN DATEDIFF(m.expiry_date, CURDATE()) <= 30 THEN 'EXPIRING SOON'
        ELSE 'OK'
    END AS expiry_status
FROM Medicines m;

-- ============================================
-- VIEW 3: Low Stock Alert
-- Medicines that need reordering
-- ============================================
CREATE VIEW vw_low_stock_alert AS
SELECT 
    m.medicine_id,
    m.medicine_name,
    m.category,
    m.stock_quantity,
    m.minimum_stock_level,
    (m.minimum_stock_level - m.stock_quantity) AS units_to_order,
    s.company_name AS supplier,
    s.phone AS supplier_phone,
    ms.supply_price
FROM Medicines m
LEFT JOIN Medicine_Suppliers ms ON m.medicine_id = ms.medicine_id
LEFT JOIN Suppliers s ON ms.supplier_id = s.supplier_id
WHERE m.stock_quantity < m.minimum_stock_level;

-- ============================================
-- VIEW 4: Expiring Medicines
-- Medicines expiring within 60 days
-- ============================================
CREATE VIEW vw_expiring_medicines AS
SELECT 
    medicine_id,
    medicine_name,
    category,
    stock_quantity,
    unit_price,
    (stock_quantity * unit_price) AS potential_loss,
    expiry_date,
    DATEDIFF(expiry_date, CURDATE()) AS days_remaining,
    CASE 
        WHEN DATEDIFF(expiry_date, CURDATE()) < 0 THEN 'EXPIRED'
        WHEN DATEDIFF(expiry_date, CURDATE()) <= 7 THEN 'CRITICAL'
        WHEN DATEDIFF(expiry_date, CURDATE()) <= 30 THEN 'WARNING'
        ELSE 'MONITOR'
    END AS urgency_level
FROM Medicines
WHERE expiry_date <= DATE_ADD(CURDATE(), INTERVAL 60 DAY)
ORDER BY expiry_date;

-- ============================================
-- VIEW 5: Customer Purchase History
-- Complete customer transaction history
-- ============================================
CREATE VIEW vw_customer_purchase_history AS
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    c.phone,
    c.registration_date,
    COUNT(DISTINCT s.sale_id) AS total_purchases,
    SUM(s.total_amount) AS total_spent,
    AVG(s.total_amount) AS average_purchase,
    MAX(s.sale_date) AS last_purchase_date,
    DATEDIFF(CURDATE(), MAX(s.sale_date)) AS days_since_last_purchase
FROM Customers c
LEFT JOIN Sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.phone, c.registration_date;

-- ============================================
-- VIEW 6: Daily Sales Report
-- Aggregated daily sales statistics
-- ============================================
CREATE VIEW vw_daily_sales_report AS
SELECT 
    DATE(sale_date) AS sale_date,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(subtotal) AS gross_sales,
    SUM(tax_amount) AS total_tax,
    SUM(discount_amount) AS total_discounts,
    SUM(total_amount) AS net_revenue,
    AVG(total_amount) AS average_transaction_value,
    MAX(total_amount) AS largest_sale
FROM Sales
WHERE payment_status = 'Paid'
GROUP BY DATE(sale_date);

-- ============================================
-- VIEW 7: Supplier Medicines Overview
-- Which supplier provides which medicines
-- ============================================
CREATE VIEW vw_supplier_medicines AS
SELECT 
    s.supplier_id,
    s.company_name AS supplier_name,
    s.contact_person,
    s.phone,
    s.city,
    m.medicine_id,
    m.medicine_name,
    m.category,
    m.unit_price AS retail_price,
    ms.supply_price,
    (m.unit_price - ms.supply_price) AS profit_margin,
    ROUND(((m.unit_price - ms.supply_price) / ms.supply_price) * 100, 2) AS profit_percentage,
    ms.last_supply_date,
    ms.quantity_supplied
FROM Suppliers s
INNER JOIN Medicine_Suppliers ms ON s.supplier_id = ms.supplier_id
INNER JOIN Medicines m ON ms.medicine_id = m.medicine_id
ORDER BY s.company_name, m.medicine_name;

-- ============================================
-- Test Views
-- ============================================
SELECT 'Testing Views:' AS '';

SELECT '--- Sales Summary (Top 5) ---' AS '';
SELECT * FROM vw_sales_summary LIMIT 5;

SELECT '--- Low Stock Alert ---' AS '';
SELECT * FROM vw_low_stock_alert;

SELECT '--- Expiring Medicines ---' AS '';
SELECT * FROM vw_expiring_medicines;

SELECT '--- Daily Sales Report ---' AS '';
SELECT * FROM vw_daily_sales_report ORDER BY sale_date DESC LIMIT 5;

