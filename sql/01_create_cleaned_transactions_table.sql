-- Project: Customer Segmentation and Behaviour Analysis
-- Script: Create Cleaned Transactions Table
-- Purpose: Define the structure for the cleaned transaction dataset.
-- Database: PostgreSQL
CREATE TABLE cleaned_transactions (
    invoice_no TEXT,
    stock_code TEXT,
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    unit_price NUMERIC(12, 2),
    customer_id INTEGER,
    country TEXT,
    transaction_type TEXT,
    line_revenue NUMERIC(14, 2)
);