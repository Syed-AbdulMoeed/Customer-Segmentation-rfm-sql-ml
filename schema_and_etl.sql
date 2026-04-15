-- ============================================
-- Customer Segmentation Project - Data Pipeline
-- ============================================

-- Step 1: Create staging table for raw CSV data
CREATE TEMP TABLE temp_table (
    invoice_no VARCHAR(7),
    stock_code VARCHAR(20),
    details VARCHAR(50),
    quanitity INT,
    invoice_date TIMESTAMP,
    unit_price FLOAT,
    customer_id TEXT,
    country VARCHAR(50)
);

-- Step 2: Load raw dataset into staging table
\copy temp_table FROM 'Online Retail.csv' WITH (FORMAT csv, HEADER true);

-- Step 3: Handle missing customer IDs
-- Assign synthetic IDs for anonymous customers based on country
UPDATE temp_table
SET customer_id = CONCAT('GUEST_', UPPER(REPLACE(country, ' ', '_')))
WHERE customer_id IS NULL OR customer_id = '';

-- Step 4: Create normalized tables

-- Product table
CREATE TABLE stocks (
    stock_code VARCHAR(20) PRIMARY KEY NOT NULL,
    details TEXT,
    unit_price FLOAT NOT NULL
);

-- Customer table
CREATE TABLE customer (
    customer_id TEXT PRIMARY KEY,
    country VARCHAR(50) NOT NULL
);

-- Transactions table (fact table)
CREATE TABLE transactions (
    invoice_no VARCHAR(7),
    stock_code VARCHAR(20),
    customer_id TEXT,
    quantity INT,
    invoice_date TIMESTAMP,
    FOREIGN KEY (stock_code) REFERENCES stocks(stock_code),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Step 5: Populate dimension tables

-- Insert unique products (latest price retained)
INSERT INTO stocks (stock_code, details, unit_price)
SELECT DISTINCT ON (stock_code)
    stock_code,
    details,
    unit_price
FROM temp_table
ORDER BY stock_code, invoice_date DESC;

-- Insert customers
INSERT INTO customer (customer_id, country)
SELECT 
    customer_id, 
    MAX(country)
FROM temp_table
GROUP BY customer_id
ON CONFLICT (customer_id) DO NOTHING;

-- Step 6: Populate transactions table
INSERT INTO transactions
SELECT 
    invoice_no,
    stock_code,
    customer_id,
    quanitity,
    invoice_date
FROM temp_table;

-- Step 7: Generate customer-level metrics (RFM base)

WITH customer_metrics AS (
    SELECT 
        t.customer_id,
        SUM(t.quantity * s.unit_price) AS total_spent,
        COUNT(DISTINCT t.invoice_no) AS frequency,
        MAX(t.invoice_date) AS last_purchase
    FROM transactions t
    JOIN stocks s ON t.stock_code = s.stock_code
    GROUP BY t.customer_id
)

SELECT 
    *,
    (total_spent / frequency) AS avg_order_val
FROM customer_metrics;

-- Note: Returns (negative quantities) can impact total_spent and recency.
-- These are handled later during analysis depending on use case.