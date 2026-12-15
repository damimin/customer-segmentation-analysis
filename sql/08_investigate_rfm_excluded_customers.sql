-- Project: Customer Segmentation and Behaviour Analysis
-- Script: Investigation of RFM-Excluded Customers
-- Purpose: Investigate identified customers absent from
--          the final RFM population.
-- Techniques: CTE, NOT EXISTS, JOIN, aggregate FILTER
-- Database: PostgreSQL
WITH missing_customers AS (
    SELECT DISTINCT ct.customer_id
    FROM cleaned_transactions ct
    WHERE ct.customer_id IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM customer_rfm_final r
          WHERE r.customer_id = ct.customer_id
      )
)
SELECT
    ct.customer_id,
    COUNT(DISTINCT ct.invoice_no) AS invoice_count,
    SUM(ct.line_revenue) AS total_revenue,
    MAX(ct.invoice_date) AS last_transaction,
    COUNT(*) FILTER (
        WHERE ct.transaction_type = 'Sale'
    ) AS sale_rows,
    COUNT(*) FILTER (
        WHERE ct.transaction_type = 'Return'
    ) AS return_rows,
    COUNT(*) FILTER (
        WHERE ct.transaction_type = 'Cancellation'
    ) AS cancellation_rows
FROM cleaned_transactions ct
JOIN missing_customers m
    ON ct.customer_id = m.customer_id
GROUP BY ct.customer_id
ORDER BY total_revenue;
