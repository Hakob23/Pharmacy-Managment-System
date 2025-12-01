-- ============================================
-- PHARMACY MANAGEMENT SYSTEM - SAMPLE DATA
-- ============================================
-- This script inserts sample data into all tables

USE pharmacy_db;

-- ============================================
-- INSERT EMPLOYEES (10 records)
-- ============================================
INSERT INTO Employees (first_name, last_name, email, phone, role, hire_date, salary) VALUES
('John', 'Smith', 'john.smith@pharmacy.com', '555-0101', 'Manager', '2020-01-15', 65000.00),
('Sarah', 'Johnson', 'sarah.j@pharmacy.com', '555-0102', 'Pharmacist', '2020-03-20', 55000.00),
('Michael', 'Williams', 'michael.w@pharmacy.com', '555-0103', 'Pharmacist', '2021-06-10', 52000.00),
('Emily', 'Brown', 'emily.b@pharmacy.com', '555-0104', 'Cashier', '2021-09-05', 32000.00),
('David', 'Jones', 'david.j@pharmacy.com', '555-0105', 'Stock Clerk', '2022-01-12', 28000.00),
('Jessica', 'Davis', 'jessica.d@pharmacy.com', '555-0106', 'Cashier', '2022-04-18', 31000.00),
('Robert', 'Miller', 'robert.m@pharmacy.com', '555-0107', 'Pharmacist', '2022-08-22', 50000.00),
('Amanda', 'Wilson', 'amanda.w@pharmacy.com', '555-0108', 'Stock Clerk', '2023-02-14', 27000.00),
('Christopher', 'Moore', 'chris.m@pharmacy.com', '555-0109', 'Cashier', '2023-05-30', 30000.00),
('Ashley', 'Taylor', 'ashley.t@pharmacy.com', '555-0110', 'Pharmacist', '2023-09-01', 48000.00);

-- ============================================
-- INSERT SUPPLIERS (8 records)
-- ============================================
INSERT INTO Suppliers (company_name, contact_person, email, phone, address, city, country) VALUES
('PharmaCorp Inc.', 'James Anderson', 'james@pharmacorp.com', '555-1001', '123 Pharma Street', 'New York', 'USA'),
('MediHealth Solutions', 'Linda Martinez', 'linda@medihealth.com', '555-1002', '456 Medical Ave', 'Los Angeles', 'USA'),
('Global Medicines Ltd.', 'Richard Thompson', 'richard@globalmeds.com', '555-1003', '789 Health Blvd', 'Chicago', 'USA'),
('BioPharm Industries', 'Patricia Garcia', 'patricia@biopharm.com', '555-1004', '321 Bio Lane', 'Houston', 'USA'),
('HealthPlus Supplies', 'Daniel Robinson', 'daniel@healthplus.com', '555-1005', '654 Wellness Road', 'Phoenix', 'USA'),
('MediCare Distributors', 'Nancy Clark', 'nancy@medicare-dist.com', '555-1006', '987 Care Street', 'Philadelphia', 'USA'),
('Premier Pharmaceuticals', 'Steven Lewis', 'steven@premierpharma.com', '555-1007', '147 Premier Way', 'San Antonio', 'USA'),
('Wellness Wholesale', 'Karen Walker', 'karen@wellnesswhole.com', '555-1008', '258 Wholesale Dr', 'San Diego', 'USA');

-- ============================================
-- INSERT MEDICINES (20 records)
-- ============================================
INSERT INTO Medicines (medicine_name, generic_name, category, dosage, unit_price, stock_quantity, minimum_stock_level, expiry_date, manufacture_date, requires_prescription, description) VALUES
('Paracetamol 500mg', 'Acetaminophen', 'Tablet', '500mg', 5.99, 500, 50, '2026-06-15', '2024-06-15', FALSE, 'Pain reliever and fever reducer'),
('Amoxicillin 250mg', 'Amoxicillin', 'Capsule', '250mg', 12.50, 200, 30, '2025-08-20', '2024-02-20', TRUE, 'Antibiotic for bacterial infections'),
('Ibuprofen 400mg', 'Ibuprofen', 'Tablet', '400mg', 8.75, 350, 40, '2026-09-30', '2024-03-30', FALSE, 'Anti-inflammatory pain reliever'),
('Omeprazole 20mg', 'Omeprazole', 'Capsule', '20mg', 15.00, 150, 25, '2025-04-10', '2024-01-10', TRUE, 'Proton pump inhibitor for acid reflux'),
('Metformin 500mg', 'Metformin HCL', 'Tablet', '500mg', 9.25, 400, 50, '2026-12-01', '2024-06-01', TRUE, 'Diabetes medication'),
('Cetirizine 10mg', 'Cetirizine HCL', 'Tablet', '10mg', 6.50, 300, 35, '2026-07-22', '2024-07-22', FALSE, 'Antihistamine for allergies'),
('Azithromycin 500mg', 'Azithromycin', 'Tablet', '500mg', 18.99, 100, 20, '2025-05-15', '2024-05-15', TRUE, 'Antibiotic for respiratory infections'),
('Lisinopril 10mg', 'Lisinopril', 'Tablet', '10mg', 11.25, 250, 30, '2026-03-28', '2024-03-28', TRUE, 'ACE inhibitor for blood pressure'),
('Atorvastatin 20mg', 'Atorvastatin', 'Tablet', '20mg', 14.50, 180, 25, '2026-01-18', '2024-01-18', TRUE, 'Cholesterol lowering medication'),
('Aspirin 100mg', 'Acetylsalicylic Acid', 'Tablet', '100mg', 4.25, 600, 60, '2027-02-14', '2024-08-14', FALSE, 'Blood thinner and pain reliever'),
('Cough Syrup Plus', 'Dextromethorphan', 'Syrup', '10mg/5ml', 7.99, 120, 20, '2025-11-30', '2024-05-30', FALSE, 'Cough suppressant'),
('Insulin Glargine', 'Insulin Glargine', 'Injection', '100U/ml', 85.00, 50, 15, '2025-03-01', '2024-09-01', TRUE, 'Long-acting insulin for diabetes'),
('Hydrocortisone Cream', 'Hydrocortisone', 'Cream', '1%', 9.50, 80, 15, '2026-08-10', '2024-02-10', FALSE, 'Anti-inflammatory skin cream'),
('Eye Drops Clear', 'Artificial Tears', 'Drops', '0.5%', 6.75, 200, 30, '2025-12-20', '2024-06-20', FALSE, 'Lubricating eye drops'),
('Salbutamol Inhaler', 'Salbutamol', 'Inhaler', '100mcg', 22.00, 75, 20, '2025-09-25', '2024-03-25', TRUE, 'Bronchodilator for asthma'),
('Vitamin D3 1000IU', 'Cholecalciferol', 'Capsule', '1000IU', 8.99, 400, 40, '2027-01-15', '2024-07-15', FALSE, 'Vitamin D supplement'),
('Losartan 50mg', 'Losartan Potassium', 'Tablet', '50mg', 13.25, 220, 30, '2026-04-05', '2024-04-05', TRUE, 'Blood pressure medication'),
('Ciprofloxacin 500mg', 'Ciprofloxacin', 'Tablet', '500mg', 16.75, 8, 20, '2025-06-18', '2024-06-18', TRUE, 'Antibiotic for urinary infections'),
('Loratadine 10mg', 'Loratadine', 'Tablet', '10mg', 5.50, 280, 35, '2026-10-12', '2024-04-12', FALSE, 'Non-drowsy antihistamine'),
('Pantoprazole 40mg', 'Pantoprazole', 'Tablet', '40mg', 12.99, 5, 25, '2025-02-28', '2024-08-28', TRUE, 'Proton pump inhibitor');

-- ============================================
-- INSERT MEDICINE_SUPPLIERS (15 records)
-- ============================================
INSERT INTO Medicine_Suppliers (medicine_id, supplier_id, supply_price, last_supply_date, quantity_supplied) VALUES
(1, 1, 3.50, '2024-10-15', 200),
(2, 2, 8.00, '2024-10-10', 100),
(3, 1, 5.50, '2024-10-12', 150),
(4, 3, 10.00, '2024-09-28', 80),
(5, 4, 6.00, '2024-10-05', 200),
(6, 5, 4.00, '2024-10-18', 150),
(7, 2, 12.50, '2024-09-20', 50),
(8, 6, 7.50, '2024-10-08', 100),
(9, 3, 9.50, '2024-10-01', 90),
(10, 1, 2.50, '2024-10-20', 300),
(11, 7, 5.00, '2024-09-15', 60),
(12, 4, 60.00, '2024-10-02', 25),
(13, 5, 6.00, '2024-09-25', 40),
(14, 8, 4.50, '2024-10-14', 100),
(15, 6, 15.00, '2024-09-30', 35);

-- ============================================
-- INSERT CUSTOMERS (15 records)
-- ============================================
INSERT INTO Customers (first_name, last_name, email, phone, address, date_of_birth, gender, registration_date, last_purchase_date) VALUES
('Alice', 'Johnson', 'alice.j@email.com', '555-2001', '101 Oak Street', '1985-03-15', 'Female', '2023-01-10', '2024-11-25'),
('Bob', 'Williams', 'bob.w@email.com', '555-2002', '202 Pine Avenue', '1978-07-22', 'Male', '2023-02-15', '2024-11-20'),
('Carol', 'Davis', 'carol.d@email.com', '555-2003', '303 Maple Drive', '1990-11-08', 'Female', '2023-03-20', '2024-11-28'),
('Daniel', 'Miller', 'daniel.m@email.com', '555-2004', '404 Cedar Lane', '1965-05-30', 'Male', '2023-04-05', '2024-11-15'),
('Eva', 'Wilson', 'eva.w@email.com', '555-2005', '505 Birch Road', '1982-09-12', 'Female', '2023-05-12', '2024-11-22'),
('Frank', 'Moore', 'frank.m@email.com', '555-2006', '606 Elm Street', '1955-01-25', 'Male', '2023-06-18', '2024-11-18'),
('Grace', 'Taylor', 'grace.t@email.com', '555-2007', '707 Willow Way', '1998-04-03', 'Female', '2023-07-22', '2024-11-30'),
('Henry', 'Anderson', 'henry.a@email.com', '555-2008', '808 Spruce Court', '1972-12-17', 'Male', '2023-08-30', '2024-11-12'),
('Ivy', 'Thomas', 'ivy.t@email.com', '555-2009', '909 Ash Boulevard', '1988-06-28', 'Female', '2023-09-14', '2024-11-27'),
('Jack', 'Jackson', 'jack.j@email.com', '555-2010', '110 Redwood Place', '1945-08-10', 'Male', '2023-10-25', '2024-11-10'),
('Kate', 'White', 'kate.w@email.com', '555-2011', '211 Sequoia Street', '1995-02-14', 'Female', '2023-11-08', '2024-11-29'),
('Leo', 'Harris', 'leo.h@email.com', '555-2012', '312 Cypress Avenue', '1980-10-05', 'Male', '2024-01-15', '2024-11-24'),
('Mia', 'Martin', 'mia.m@email.com', '555-2013', '413 Juniper Lane', '1992-07-19', 'Female', '2024-02-20', '2024-11-21'),
('Noah', 'Garcia', 'noah.g@email.com', '555-2014', '514 Palm Drive', '1968-03-08', 'Male', '2024-03-10', '2024-11-16'),
('Olivia', 'Martinez', 'olivia.m@email.com', '555-2015', '615 Magnolia Road', '2000-11-22', 'Female', '2024-04-05', '2024-11-26');

-- ============================================
-- INSERT PRESCRIPTIONS (12 records)
-- ============================================
INSERT INTO Prescriptions (customer_id, doctor_name, doctor_license_no, hospital_clinic, prescription_date, validity_end_date, diagnosis, notes, is_fulfilled) VALUES
(1, 'Dr. William Carter', 'MD-12345', 'City General Hospital', '2024-11-01', '2024-12-01', 'Bacterial Infection', 'Take with food', TRUE),
(2, 'Dr. Elizabeth Reed', 'MD-23456', 'HealthFirst Clinic', '2024-11-05', '2024-12-05', 'Type 2 Diabetes', 'Monitor blood sugar regularly', TRUE),
(3, 'Dr. James Mitchell', 'MD-34567', 'Wellness Medical Center', '2024-11-10', '2024-12-10', 'Hypertension', 'Low sodium diet recommended', TRUE),
(4, 'Dr. William Carter', 'MD-12345', 'City General Hospital', '2024-11-12', '2024-12-12', 'Acid Reflux', 'Avoid spicy foods', TRUE),
(5, 'Dr. Susan Parker', 'MD-45678', 'Family Care Clinic', '2024-11-15', '2024-12-15', 'Respiratory Infection', 'Complete full course', FALSE),
(6, 'Dr. Elizabeth Reed', 'MD-23456', 'HealthFirst Clinic', '2024-11-18', '2024-12-18', 'High Cholesterol', 'Follow up in 3 months', TRUE),
(7, 'Dr. Robert Kim', 'MD-56789', 'Metro Health Hospital', '2024-11-20', '2024-12-20', 'Asthma', 'Use inhaler as needed', TRUE),
(8, 'Dr. James Mitchell', 'MD-34567', 'Wellness Medical Center', '2024-11-22', '2024-12-22', 'UTI', 'Drink plenty of water', FALSE),
(9, 'Dr. Susan Parker', 'MD-45678', 'Family Care Clinic', '2024-11-24', '2024-12-24', 'Type 2 Diabetes', 'Annual eye exam recommended', TRUE),
(10, 'Dr. William Carter', 'MD-12345', 'City General Hospital', '2024-11-25', '2024-12-25', 'Hypertension', 'Monitor BP daily', TRUE),
(1, 'Dr. Robert Kim', 'MD-56789', 'Metro Health Hospital', '2024-11-26', '2024-12-26', 'Bronchitis', 'Rest recommended', FALSE),
(3, 'Dr. Elizabeth Reed', 'MD-23456', 'HealthFirst Clinic', '2024-11-28', '2024-12-28', 'Acid Reflux', 'Lifestyle changes advised', TRUE);

-- ============================================
-- INSERT SALES (20 records)
-- ============================================
INSERT INTO Sales (customer_id, employee_id, prescription_id, sale_date, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status) VALUES
(1, 2, 1, '2024-11-01 09:30:00', 25.00, 2.00, 0.00, 27.00, 'Credit Card', 'Paid'),
(2, 3, 2, '2024-11-02 10:15:00', 18.50, 1.48, 0.00, 19.98, 'Cash', 'Paid'),
(3, 2, 3, '2024-11-03 11:00:00', 22.50, 1.80, 2.00, 22.30, 'Debit Card', 'Paid'),
(4, 4, 4, '2024-11-05 14:20:00', 30.00, 2.40, 0.00, 32.40, 'Cash', 'Paid'),
(5, 2, NULL, '2024-11-06 09:45:00', 12.99, 1.04, 0.00, 14.03, 'Credit Card', 'Paid'),
(6, 3, 6, '2024-11-08 13:30:00', 29.00, 2.32, 3.00, 28.32, 'Insurance', 'Paid'),
(7, 4, 7, '2024-11-10 10:00:00', 44.00, 3.52, 0.00, 47.52, 'Credit Card', 'Paid'),
(NULL, 6, NULL, '2024-11-11 15:45:00', 8.99, 0.72, 0.00, 9.71, 'Cash', 'Paid'),
(8, 2, NULL, '2024-11-12 11:20:00', 15.50, 1.24, 0.00, 16.74, 'Debit Card', 'Paid'),
(9, 3, 9, '2024-11-14 09:00:00', 18.50, 1.48, 0.00, 19.98, 'Cash', 'Paid'),
(10, 4, 10, '2024-11-15 14:00:00', 24.50, 1.96, 2.50, 23.96, 'Credit Card', 'Paid'),
(1, 2, NULL, '2024-11-16 10:30:00', 11.98, 0.96, 0.00, 12.94, 'Cash', 'Paid'),
(11, 6, NULL, '2024-11-18 13:15:00', 6.50, 0.52, 0.00, 7.02, 'Cash', 'Paid'),
(12, 3, NULL, '2024-11-20 11:45:00', 35.24, 2.82, 0.00, 38.06, 'Debit Card', 'Paid'),
(13, 2, NULL, '2024-11-22 09:30:00', 14.49, 1.16, 0.00, 15.65, 'Credit Card', 'Paid'),
(14, 4, NULL, '2024-11-24 15:00:00', 19.25, 1.54, 0.00, 20.79, 'Cash', 'Paid'),
(15, 6, NULL, '2024-11-25 10:00:00', 42.00, 3.36, 5.00, 40.36, 'Insurance', 'Paid'),
(3, 3, 12, '2024-11-26 14:30:00', 27.99, 2.24, 0.00, 30.23, 'Credit Card', 'Paid'),
(7, 2, NULL, '2024-11-28 11:00:00', 16.50, 1.32, 0.00, 17.82, 'Cash', 'Paid'),
(1, 4, NULL, '2024-11-30 09:15:00', 23.75, 1.90, 0.00, 25.65, 'Debit Card', 'Paid');

-- ============================================
-- INSERT SALE_ITEMS (35 records)
-- ============================================
INSERT INTO Sale_Items (sale_id, medicine_id, quantity, unit_price, discount_percent, line_total) VALUES
(1, 2, 2, 12.50, 0.00, 25.00),
(2, 5, 2, 9.25, 0.00, 18.50),
(3, 8, 2, 11.25, 0.00, 22.50),
(4, 4, 2, 15.00, 0.00, 30.00),
(5, 20, 1, 12.99, 0.00, 12.99),
(6, 9, 2, 14.50, 0.00, 29.00),
(7, 15, 2, 22.00, 0.00, 44.00),
(8, 16, 1, 8.99, 0.00, 8.99),
(9, 3, 1, 8.75, 0.00, 8.75),
(9, 6, 1, 6.50, 0.00, 6.50),
(9, 14, 1, 6.75, 0.00, 6.75),
(10, 5, 2, 9.25, 0.00, 18.50),
(11, 17, 1, 13.25, 0.00, 13.25),
(11, 8, 1, 11.25, 0.00, 11.25),
(12, 1, 2, 5.99, 0.00, 11.98),
(13, 6, 1, 6.50, 0.00, 6.50),
(14, 1, 3, 5.99, 0.00, 17.97),
(14, 11, 1, 7.99, 0.00, 7.99),
(14, 10, 2, 4.25, 0.00, 8.50),
(14, 14, 1, 6.75, 0.00, 6.75),
(15, 3, 1, 8.75, 0.00, 8.75),
(15, 19, 1, 5.50, 0.00, 5.50),
(16, 5, 2, 9.25, 0.00, 18.50),
(16, 1, 1, 5.99, 0.00, 5.99),
(17, 12, 1, 85.00, 0.00, 85.00),
(18, 4, 1, 15.00, 0.00, 15.00),
(18, 20, 1, 12.99, 0.00, 12.99),
(19, 6, 2, 6.50, 0.00, 13.00),
(19, 10, 1, 4.25, 0.00, 4.25),
(20, 1, 2, 5.99, 0.00, 11.98),
(20, 3, 1, 8.75, 0.00, 8.75),
(20, 6, 1, 6.50, 0.00, 6.50);

-- ============================================
-- Verify data insertion
-- ============================================
SELECT 'Employees' AS TableName, COUNT(*) AS RecordCount FROM Employees
UNION ALL
SELECT 'Suppliers', COUNT(*) FROM Suppliers
UNION ALL
SELECT 'Medicines', COUNT(*) FROM Medicines
UNION ALL
SELECT 'Medicine_Suppliers', COUNT(*) FROM Medicine_Suppliers
UNION ALL
SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL
SELECT 'Prescriptions', COUNT(*) FROM Prescriptions
UNION ALL
SELECT 'Sales', COUNT(*) FROM Sales
UNION ALL
SELECT 'Sale_Items', COUNT(*) FROM Sale_Items;

