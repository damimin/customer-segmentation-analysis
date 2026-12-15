-- Script: RFM Transaction Filtering
-- Purpose: Include sale transactions belonging to
--          identified customers in the RFM analysis.
-- Source: cleaned_transactions
-- Database: PostgreSQL

CREATE OR REPLACE VIEW customer_rfm_transactions AS
SELECT
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,
    transaction_type,
    line_revenue
FROM cleaned_transactions
WHERE transaction_type = 'Sale'
  AND customer_id IS NOT NULL;
