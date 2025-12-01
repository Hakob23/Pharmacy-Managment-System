-- ============================================
-- PHARMACY MANAGEMENT SYSTEM - TRIGGERS
-- ============================================
-- This file contains database triggers for automatic operations

USE pharmacy_db;

-- ============================================
-- Create Alert/Log Table for Low Stock Notifications
-- ============================================
DROP TABLE IF EXISTS Stock_Alerts;
CREATE TABLE Stock_Alerts (
    alert_id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_id INT NOT NULL,
    medicine_name VARCHAR(100),
    alert_type ENUM('LOW_STOCK', 'OUT_OF_STOCK', 'EXPIRING_SOON', 'EXPIRED') NOT NULL,
    current_quantity INT,
    minimum_level INT,
    alert_message TEXT,
    is_resolved BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id) ON DELETE CASCADE
);

-- ============================================
-- Create Audit Log Table for Tracking Changes
-- ============================================
DROP TABLE IF EXISTS Audit_Log;
CREATE TABLE Audit_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INT,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Drop existing triggers if they exist
DROP TRIGGER IF EXISTS trg_reduce_stock_after_sale;
DROP TRIGGER IF EXISTS trg_check_low_stock;
DROP TRIGGER IF EXISTS trg_update_customer_last_purchase;
DROP TRIGGER IF EXISTS trg_restore_stock_on_delete;
DROP TRIGGER IF EXISTS trg_validate_sale_item;
DROP TRIGGER IF EXISTS trg_update_sale_totals;
DROP TRIGGER IF EXISTS trg_log_medicine_changes;

DELIMITER //

-- ============================================
-- TRIGGER 1: Automatically Reduce Stock When Sale Item is Added
-- Decreases medicine stock quantity after each sale
-- ============================================
CREATE TRIGGER trg_reduce_stock_after_sale
AFTER INSERT ON Sale_Items
FOR EACH ROW
BEGIN
    -- Reduce stock quantity for the sold medicine
    UPDATE Medicines
    SET stock_quantity = stock_quantity - NEW.quantity,
        updated_at = CURRENT_TIMESTAMP
    WHERE medicine_id = NEW.medicine_id;
END //

-- ============================================
-- TRIGGER 2: Alert When Medicine Stock Goes Below Minimum Level
-- Creates an alert record when stock is low
-- ============================================
CREATE TRIGGER trg_check_low_stock
AFTER UPDATE ON Medicines
FOR EACH ROW
BEGIN
    -- Check if stock fell below minimum level
    IF NEW.stock_quantity < NEW.minimum_stock_level AND 
       (OLD.stock_quantity >= OLD.minimum_stock_level OR OLD.stock_quantity != NEW.stock_quantity) THEN
        
        -- Check if medicine is out of stock
        IF NEW.stock_quantity = 0 THEN
            INSERT INTO Stock_Alerts (medicine_id, medicine_name, alert_type, current_quantity, minimum_level, alert_message)
            VALUES (
                NEW.medicine_id,
                NEW.medicine_name,
                'OUT_OF_STOCK',
                NEW.stock_quantity,
                NEW.minimum_stock_level,
                CONCAT('URGENT: ', NEW.medicine_name, ' is OUT OF STOCK! Immediate reorder required.')
            );
        ELSE
            INSERT INTO Stock_Alerts (medicine_id, medicine_name, alert_type, current_quantity, minimum_level, alert_message)
            VALUES (
                NEW.medicine_id,
                NEW.medicine_name,
                'LOW_STOCK',
                NEW.stock_quantity,
                NEW.minimum_stock_level,
                CONCAT('WARNING: ', NEW.medicine_name, ' stock is low. Current: ', NEW.stock_quantity, ', Minimum: ', NEW.minimum_stock_level)
            );
        END IF;
    END IF;
END //

-- ============================================
-- TRIGGER 3: Update Customer Last Purchase Date
-- Automatically updates when customer makes a purchase
-- ============================================
CREATE TRIGGER trg_update_customer_last_purchase
AFTER INSERT ON Sales
FOR EACH ROW
BEGIN
    -- Update customer's last purchase date if customer exists
    IF NEW.customer_id IS NOT NULL THEN
        UPDATE Customers
        SET last_purchase_date = DATE(NEW.sale_date)
        WHERE customer_id = NEW.customer_id;
    END IF;
END //

-- ============================================
-- TRIGGER 4: Restore Stock When Sale Item is Deleted
-- Restores stock if a sale item is removed (e.g., refund)
-- ============================================
CREATE TRIGGER trg_restore_stock_on_delete
AFTER DELETE ON Sale_Items
FOR EACH ROW
BEGIN
    -- Restore stock quantity for the deleted sale item
    UPDATE Medicines
    SET stock_quantity = stock_quantity + OLD.quantity,
        updated_at = CURRENT_TIMESTAMP
    WHERE medicine_id = OLD.medicine_id;
END //

-- ============================================
-- TRIGGER 5: Validate Sale Item Before Insert
-- Prevents sale if insufficient stock or medicine expired
-- ============================================
CREATE TRIGGER trg_validate_sale_item
BEFORE INSERT ON Sale_Items
FOR EACH ROW
BEGIN
    DECLARE available_stock INT;
    DECLARE medicine_expiry DATE;
    DECLARE medicine_name_var VARCHAR(100);
    
    -- Get medicine details
    SELECT stock_quantity, expiry_date, medicine_name 
    INTO available_stock, medicine_expiry, medicine_name_var
    FROM Medicines
    WHERE medicine_id = NEW.medicine_id;
    
    -- Check if medicine exists
    IF available_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Medicine not found';
    END IF;
    
    -- Check if enough stock is available
    IF NEW.quantity > available_stock THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Insufficient stock available for this medicine';
    END IF;
    
    -- Check if medicine is expired
    IF medicine_expiry < CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Cannot sell expired medicine';
    END IF;
    
    -- Auto-calculate line total if not provided
    IF NEW.line_total IS NULL OR NEW.line_total = 0 THEN
        SET NEW.line_total = NEW.quantity * NEW.unit_price * (1 - NEW.discount_percent / 100);
    END IF;
END //

-- ============================================
-- TRIGGER 6: Update Sale Totals After Sale Item Changes
-- Automatically recalculates sale totals
-- ============================================
CREATE TRIGGER trg_update_sale_totals
AFTER INSERT ON Sale_Items
FOR EACH ROW
BEGIN
    DECLARE new_subtotal DECIMAL(10,2);
    
    -- Calculate new subtotal
    SELECT COALESCE(SUM(line_total), 0) INTO new_subtotal
    FROM Sale_Items
    WHERE sale_id = NEW.sale_id;
    
    -- Update the sale with new totals
    UPDATE Sales
    SET subtotal = new_subtotal,
        tax_amount = new_subtotal * 0.08,  -- Assuming 8% tax
        total_amount = new_subtotal + (new_subtotal * 0.08) - discount_amount
    WHERE sale_id = NEW.sale_id;
END //

-- ============================================
-- TRIGGER 7: Log Medicine Changes (Audit Trail)
-- Records all changes to medicine records
-- ============================================
CREATE TRIGGER trg_log_medicine_changes
AFTER UPDATE ON Medicines
FOR EACH ROW
BEGIN
    INSERT INTO Audit_Log (table_name, operation, record_id, old_values, new_values, changed_by)
    VALUES (
        'Medicines',
        'UPDATE',
        NEW.medicine_id,
        CONCAT('name:', OLD.medicine_name, ', price:', OLD.unit_price, ', qty:', OLD.stock_quantity),
        CONCAT('name:', NEW.medicine_name, ', price:', NEW.unit_price, ', qty:', NEW.stock_quantity),
        CURRENT_USER()
    );
END //

DELIMITER ;

-- ============================================
-- Verify Triggers Created
-- ============================================
SELECT 'Triggers created successfully!' AS Status;

SHOW TRIGGERS;

-- ============================================
-- Test the Triggers
-- ============================================

-- Test: Insert a sale item (this should reduce stock and update customer)
SELECT '--- Before Test Sale ---' AS '';
SELECT medicine_id, medicine_name, stock_quantity FROM Medicines WHERE medicine_id = 1;

-- Create a test sale
INSERT INTO Sales (customer_id, employee_id, sale_date, payment_method)
VALUES (1, 2, NOW(), 'Cash');

-- Get the last inserted sale_id
SET @test_sale_id = LAST_INSERT_ID();

-- Add sale item (this triggers stock reduction)
INSERT INTO Sale_Items (sale_id, medicine_id, quantity, unit_price, line_total)
VALUES (@test_sale_id, 1, 5, 5.99, 29.95);

SELECT '--- After Test Sale (Stock should be reduced by 5) ---' AS '';
SELECT medicine_id, medicine_name, stock_quantity FROM Medicines WHERE medicine_id = 1;

-- Check if any alerts were created
SELECT '--- Stock Alerts ---' AS '';
SELECT * FROM Stock_Alerts ORDER BY created_at DESC LIMIT 5;

-- Check audit log
SELECT '--- Audit Log ---' AS '';
SELECT * FROM Audit_Log ORDER BY changed_at DESC LIMIT 5;

-- Check customer last purchase date was updated
SELECT '--- Customer Last Purchase Update ---' AS '';
SELECT customer_id, CONCAT(first_name, ' ', last_name) AS name, last_purchase_date 
FROM Customers WHERE customer_id = 1;

