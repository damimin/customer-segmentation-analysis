-- Project: Customer Segmentation and Behaviour Analysis
-- Script: Customer-Level RFM Calculation
-- Purpose: Calculate Recency, Frequency and Monetary
--          metrics for each customer.
-- Source: customer_rfm_transactions
-- Reference date: 2011-12-10
-- Database: PostgreSQL

CREATE OR REPLACE VIEW customer_rfm AS
SELECT
    customer_id,
    MAX(invoice_date) AS last_purchase_date,
    COUNT(DISTINCT invoice_no) AS frequency,
    SUM(line_revenue) AS monetary,
    '2011-12-10'::date - MAX(invoice_date)::date
        AS recency_days
FROM customer_rfm_transactions
GROUP BY customer_id;
