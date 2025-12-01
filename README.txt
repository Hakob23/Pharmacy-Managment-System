================================================================================
                    PHARMACY MANAGEMENT SYSTEM DATABASE
                         Database Project Documentation
================================================================================

PROJECT OVERVIEW
--------------------------------------------------------------------------------
This database system manages a pharmacy store's operations including medicines,
suppliers, customers, prescriptions, sales, and inventory management.

AUTHOR: Hakob Arshakyan
DATE: December 2025
DATABASE: MySQL 8.0+

================================================================================
                              PROJECT STRUCTURE
================================================================================

Pharmacy_Management_System/
├── pharmacy_erd.drawio      - Entity Relationship Diagram (create in DrawIO)
├── normalization.pdf        - Normalization report (create separately)
├── create.sql               - Database and table creation scripts
├── insert.sql               - Sample data insertion
├── queries.sql              - 18 useful SQL queries
├── advanced_features.sql    - Indexes, Functions, and Views
├── triggers.sql             - Automatic triggers for business logic
└── README.txt               - This documentation file

================================================================================
                              DATABASE ENTITIES
================================================================================

The system contains 8 main tables plus 2 system tables:

MAIN TABLES:
1. Employees        - Pharmacist and staff information
2. Suppliers        - Supplier company details
3. Medicines        - Medicine inventory with pricing and expiry
4. Medicine_Suppliers - Junction table linking medicines to suppliers
5. Customers        - Customer records and contact info
6. Prescriptions    - Doctor prescriptions and validity
7. Sales            - Transaction records and billing
8. Sale_Items       - Individual items in each sale

SYSTEM TABLES (created by triggers.sql):
9. Stock_Alerts     - Low stock and expiry notifications
10. Audit_Log       - Change tracking for medicines

================================================================================
                           TABLE RELATIONSHIPS
================================================================================

- Employees (1) -----> (M) Sales
- Customers (1) -----> (M) Sales
- Customers (1) -----> (M) Prescriptions
- Prescriptions (1) -> (M) Sales
- Sales (1) ---------> (M) Sale_Items
- Medicines (1) -----> (M) Sale_Items
- Medicines (M) <----> (M) Suppliers (via Medicine_Suppliers)

================================================================================
                          INSTALLATION GUIDE
================================================================================

PREREQUISITES:
- MySQL Server 8.0 or higher
- MySQL Workbench or command line client

STEP 1: Create Database and Tables
-----------------------------------
Run the following command in MySQL:

    SOURCE create.sql;

Or in MySQL Workbench: File > Run SQL Script > select create.sql

STEP 2: Insert Sample Data
-----------------------------------
    SOURCE insert.sql;

STEP 3: Create Advanced Features (Indexes, Functions, Views)
-----------------------------------
    SOURCE advanced_features.sql;

STEP 4: Create Triggers
-----------------------------------
    SOURCE triggers.sql;

STEP 5: Test Queries
-----------------------------------
    SOURCE queries.sql;

================================================================================
                              FEATURES LIST
================================================================================

1. MEDICINE MANAGEMENT
   - Track medicines with name, type, dosage, price
   - Monitor stock levels and expiration dates
   - Categorize medicines (Tablet, Syrup, Injection, etc.)

2. SUPPLIER MANAGEMENT
   - Store supplier information
   - Track which suppliers provide which medicines
   - Monitor supply prices and dates

3. CUSTOMER MANAGEMENT
   - Maintain customer records
   - Track purchase history
   - Store prescription information

4. SALES & BILLING
   - Record daily sales transactions
   - Calculate totals with tax and discounts
   - Track payment methods

5. PRESCRIPTION HANDLING
   - Store doctor prescriptions
   - Link prescriptions to sales
   - Track prescription validity

6. EMPLOYEE MANAGEMENT
   - Store staff information
   - Track who processes each sale

================================================================================
                              QUERIES INCLUDED
================================================================================

The queries.sql file contains 18 queries demonstrating:

1.  Aggregation       - Total revenue per month
2.  GROUP BY          - Count medicines by category
3.  JOIN              - Sales with customer and employee names
4.  EXISTS Subquery   - Customers who bought antibiotics
5.  IN Clause         - Medicines from specific suppliers
6.  Complex JOIN      - Prescription details with purchases
7.  HAVING            - Suppliers with multiple medicines
8.  Date Functions    - Medicines expiring in 30 days
9.  Low Stock         - Medicines below minimum level
10. Daily Sales       - Sales for specific date
11. Supplier Report   - Medicines from specific supplier
12. Customer Search   - Customers who bought specific medicine
13. Top Sellers       - Most sold medicines
14. Doctor Search     - Prescriptions by specific doctor
15. Performance       - Employee sales performance
16. NOT IN Subquery   - Medicines not sold yet
17. Payment Analysis  - Revenue by payment method
18. Inventory Value   - Total value by category

================================================================================
                            ADVANCED FEATURES
================================================================================

INDEXES (10 indexes for faster queries):
- idx_medicine_name, idx_medicine_category, idx_medicine_expiry
- idx_customer_name, idx_customer_email
- idx_sale_date, idx_prescription_date, idx_doctor_name
- idx_employee_role, idx_sale_items_sale

FUNCTIONS (5 custom functions):
1. calculate_total_bill()     - Calculate bill with tax and discount
2. check_stock_availability() - Check if quantity is available
3. get_days_until_expiry()    - Days until medicine expires
4. calculate_discount()       - Calculate discount based on amount
5. get_customer_total_spent() - Total spent by customer

VIEWS (7 views for reports):
1. vw_sales_summary           - Comprehensive sales overview
2. vw_inventory_report        - Stock status with alerts
3. vw_low_stock_alert         - Medicines needing reorder
4. vw_expiring_medicines      - Medicines expiring soon
5. vw_customer_purchase_history - Customer transaction summary
6. vw_daily_sales_report      - Daily sales statistics
7. vw_supplier_medicines      - Supplier-medicine relationships

================================================================================
                              TRIGGERS
================================================================================

7 triggers for automated business logic:

1. trg_reduce_stock_after_sale    - Auto-reduce stock when sold
2. trg_check_low_stock            - Alert when stock is low
3. trg_update_customer_last_purchase - Update customer activity
4. trg_restore_stock_on_delete    - Restore stock on refund
5. trg_validate_sale_item         - Prevent invalid sales
6. trg_update_sale_totals         - Auto-calculate sale totals
7. trg_log_medicine_changes       - Audit trail for changes

================================================================================
                          SAMPLE DATA SUMMARY
================================================================================

- Employees:          10 records
- Suppliers:           8 records
- Medicines:          20 records
- Medicine_Suppliers: 15 records
- Customers:          15 records
- Prescriptions:      12 records
- Sales:              20 records
- Sale_Items:         32 records
