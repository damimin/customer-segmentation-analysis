-- Project: Customer Segmentation and Behaviour Analysis
-- Script: RFM Eligibility Filter
-- Purpose: Retain customers with positive monetary value
--          for RFM scoring.
-- Source: customer_rfm
-- Database: PostgreSQL

CREATE OR REPLACE VIEW customer_rfm_eligible AS
SELECT
    customer_id,
    last_purchase_date,
    frequency,
    monetary,
    recency_days
FROM customer_rfm
WHERE monetary > 0::numeric;
