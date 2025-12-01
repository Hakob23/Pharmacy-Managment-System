-- ============================================
-- PHARMACY MANAGEMENT SYSTEM - SQL QUERIES
-- ============================================
-- This file contains 15+ useful queries demonstrating various SQL concepts

USE pharmacy_db;

-- ============================================
-- QUERY 1: AGGREGATION - Total Revenue Per Month
-- Calculates total sales revenue grouped by month
-- ============================================
SELECT 
    YEAR(sale_date) AS sale_year,
    MONTH(sale_date) AS sale_month,
    MONTHNAME(sale_date) AS month_name,
    COUNT(*) AS total_transactions,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_sale
FROM Sales
WHERE payment_status = 'Paid'
GROUP BY YEAR(sale_date), MONTH(sale_date), MONTHNAME(sale_date)
ORDER BY sale_year, sale_month;

-- ============================================
-- QUERY 2: GROUP BY - Count Medicines by Category
-- Shows how many medicines exist in each category
-- ============================================
SELECT 
    category,
    COUNT(*) AS medicine_count,
    SUM(stock_quantity) AS total_stock,
    AVG(unit_price) AS average_price,
    MIN(unit_price) AS min_price,
    MAX(unit_price) AS max_price
FROM Medicines
GROUP BY category
ORDER BY medicine_count DESC;

-- ============================================
-- QUERY 3: JOIN - List Sales with Customer and Employee Names
-- Shows complete sale information with related names
-- ============================================
SELECT 
    s.sale_id,
    s.sale_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.role AS employee_role,
    s.total_amount,
    s.payment_method,
    s.payment_status
FROM Sales s
LEFT JOIN Customers c ON s.customer_id = c.customer_id
INNER JOIN Employees e ON s.employee_id = e.employee_id
ORDER BY s.sale_date DESC;

-- ============================================
-- QUERY 4: SUBQUERY with EXISTS - Find Customers Who Bought Antibiotics
-- Identifies customers who purchased antibiotic medicines
-- ============================================
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    c.phone
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Sales s
    INNER JOIN Sale_Items si ON s.sale_id = si.sale_id
    INNER JOIN Medicines m ON si.medicine_id = m.medicine_id
    WHERE s.customer_id = c.customer_id
    AND (m.medicine_name LIKE '%Amoxicillin%' 
         OR m.medicine_name LIKE '%Azithromycin%' 
         OR m.medicine_name LIKE '%Ciprofloxacin%')
);

-- ============================================
-- QUERY 5: IN Clause - Find Medicines from Specific Suppliers
-- Lists medicines supplied by selected suppliers
-- ============================================
SELECT 
    m.medicine_id,
    m.medicine_name,
    m.category,
    m.unit_price,
    m.stock_quantity,
    s.company_name AS supplier
FROM Medicines m
INNER JOIN Medicine_Suppliers ms ON m.medicine_id = ms.medicine_id
INNER JOIN Suppliers s ON ms.supplier_id = s.supplier_id
WHERE s.supplier_id IN (1, 2, 3)
ORDER BY s.company_name, m.medicine_name;

-- ============================================
-- QUERY 6: COMPLEX JOIN - Prescription Details with Doctor and Medicine Info
-- Shows complete prescription information with linked purchases
-- ============================================
SELECT 
    p.prescription_id,
    CONCAT(c.first_name, ' ', c.last_name) AS patient_name,
    p.doctor_name,
    p.hospital_clinic,
    p.prescription_date,
    p.validity_end_date,
    p.diagnosis,
    CASE WHEN p.is_fulfilled THEN 'Yes' ELSE 'No' END AS fulfilled,
    s.sale_id,
    s.sale_date,
    s.total_amount
FROM Prescriptions p
INNER JOIN Customers c ON p.customer_id = c.customer_id
LEFT JOIN Sales s ON p.prescription_id = s.prescription_id
ORDER BY p.prescription_date DESC;

-- ============================================
-- QUERY 7: HAVING Clause - Suppliers with More Than 5 Medicines
-- Lists suppliers who supply multiple medicines
-- ============================================
SELECT 
    s.supplier_id,
    s.company_name,
    s.contact_person,
    s.phone,
    COUNT(ms.medicine_id) AS medicines_supplied,
    SUM(ms.quantity_supplied) AS total_quantity_supplied,
    AVG(ms.supply_price) AS average_supply_price
FROM Suppliers s
INNER JOIN Medicine_Suppliers ms ON s.supplier_id = ms.supplier_id
GROUP BY s.supplier_id, s.company_name, s.contact_person, s.phone
HAVING COUNT(ms.medicine_id) >= 2
ORDER BY medicines_supplied DESC;

-- ============================================
-- QUERY 8: DATE FUNCTIONS - Medicines Expiring in Next 30 Days
-- Critical alert for medicines near expiry
-- ============================================
SELECT 
    medicine_id,
    medicine_name,
    category,
    stock_quantity,
    expiry_date,
    DATEDIFF(expiry_date, CURDATE()) AS days_until_expiry,
    CASE 
        WHEN DATEDIFF(expiry_date, CURDATE()) < 0 THEN 'EXPIRED'
        WHEN DATEDIFF(expiry_date, CURDATE()) <= 7 THEN 'CRITICAL'
        WHEN DATEDIFF(expiry_date, CURDATE()) <= 30 THEN 'WARNING'
        ELSE 'OK'
    END AS status
FROM Medicines
WHERE expiry_date <= DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY expiry_date ASC;

-- ============================================
-- QUERY 9: Find Medicines that are LOW IN STOCK
-- Shows medicines below their minimum stock level
-- ============================================
SELECT 
    medicine_id,
    medicine_name,
    category,
    stock_quantity,
    minimum_stock_level,
    (minimum_stock_level - stock_quantity) AS units_needed,
    unit_price,
    (minimum_stock_level - stock_quantity) * unit_price AS restock_cost_estimate
FROM Medicines
WHERE stock_quantity < minimum_stock_level
ORDER BY (minimum_stock_level - stock_quantity) DESC;

-- ============================================
-- QUERY 10: Calculate Total Sales for a Specific Date
-- Daily sales summary
-- ============================================
SELECT 
    DATE(sale_date) AS sale_date,
    COUNT(*) AS number_of_sales,
    SUM(subtotal) AS subtotal,
    SUM(tax_amount) AS total_tax,
    SUM(discount_amount) AS total_discount,
    SUM(total_amount) AS total_revenue
FROM Sales
WHERE DATE(sale_date) = '2024-11-15'
GROUP BY DATE(sale_date);

-- ============================================
-- QUERY 11: List All Medicines from a Specific Supplier
-- Detailed supplier inventory report
-- ============================================
SELECT 
    m.medicine_id,
    m.medicine_name,
    m.generic_name,
    m.category,
    m.dosage,
    m.unit_price AS retail_price,
    ms.supply_price,
    (m.unit_price - ms.supply_price) AS profit_margin,
    m.stock_quantity,
    ms.last_supply_date
FROM Medicines m
INNER JOIN Medicine_Suppliers ms ON m.medicine_id = ms.medicine_id
INNER JOIN Suppliers s ON ms.supplier_id = s.supplier_id
WHERE s.company_name = 'PharmaCorp Inc.'
ORDER BY m.medicine_name;

-- ============================================
-- QUERY 12: Find Customers Who Bought a Specific Medicine
-- Customer purchase tracking for specific product
-- ============================================
SELECT DISTINCT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    c.phone,
    COUNT(si.sale_item_id) AS times_purchased,
    SUM(si.quantity) AS total_quantity_bought,
    MAX(s.sale_date) AS last_purchase_date
FROM Customers c
INNER JOIN Sales s ON c.customer_id = s.customer_id
INNER JOIN Sale_Items si ON s.sale_id = si.sale_id
INNER JOIN Medicines m ON si.medicine_id = m.medicine_id
WHERE m.medicine_name LIKE '%Paracetamol%'
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.phone
ORDER BY total_quantity_bought DESC;

-- ============================================
-- QUERY 13: Find the Most Sold Medicines
-- Top selling products report
-- ============================================
SELECT 
    m.medicine_id,
    m.medicine_name,
    m.category,
    m.unit_price,
    COUNT(si.sale_item_id) AS times_sold,
    SUM(si.quantity) AS total_units_sold,
    SUM(si.line_total) AS total_revenue
FROM Medicines m
INNER JOIN Sale_Items si ON m.medicine_id = si.medicine_id
GROUP BY m.medicine_id, m.medicine_name, m.category, m.unit_price
ORDER BY total_units_sold DESC
LIMIT 10;

-- ============================================
-- QUERY 14: List Prescriptions by a Specific Doctor
-- Doctor prescription tracking
-- ============================================
SELECT 
    p.prescription_id,
    CONCAT(c.first_name, ' ', c.last_name) AS patient_name,
    p.prescription_date,
    p.validity_end_date,
    p.diagnosis,
    p.notes,
    CASE WHEN p.is_fulfilled THEN 'Fulfilled' ELSE 'Pending' END AS status
FROM Prescriptions p
INNER JOIN Customers c ON p.customer_id = c.customer_id
WHERE p.doctor_name = 'Dr. William Carter'
ORDER BY p.prescription_date DESC;

-- ============================================
-- QUERY 15: Employee Sales Performance Report
-- Shows sales performance by employee
-- ============================================
SELECT 
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.role,
    COUNT(s.sale_id) AS total_sales,
    SUM(s.total_amount) AS total_revenue,
    AVG(s.total_amount) AS average_sale_value,
    MAX(s.total_amount) AS highest_sale
FROM Employees e
LEFT JOIN Sales s ON e.employee_id = s.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name, e.role
HAVING COUNT(s.sale_id) > 0
ORDER BY total_revenue DESC;

-- ============================================
-- QUERY 16: SUBQUERY - Find Medicines Not Sold Yet
-- Inventory analysis for non-moving stock
-- ============================================
SELECT 
    m.medicine_id,
    m.medicine_name,
    m.category,
    m.stock_quantity,
    m.unit_price,
    m.expiry_date
FROM Medicines m
WHERE m.medicine_id NOT IN (
    SELECT DISTINCT medicine_id 
    FROM Sale_Items
)
ORDER BY m.expiry_date;

-- ============================================
-- QUERY 17: Payment Method Analysis
-- Revenue breakdown by payment type
-- ============================================
SELECT 
    payment_method,
    COUNT(*) AS transaction_count,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_transaction,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Sales), 2) AS percentage
FROM Sales
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- ============================================
-- QUERY 18: Monthly Inventory Value Report
-- Total value of current inventory
-- ============================================
SELECT 
    category,
    COUNT(*) AS product_count,
    SUM(stock_quantity) AS total_units,
    SUM(stock_quantity * unit_price) AS inventory_value
FROM Medicines
GROUP BY category
WITH ROLLUP;

