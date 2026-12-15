-- Project: Customer Segmentation and Behaviour Analysis
-- Script: RFM Scoring Logic
-- Purpose: Assign Recency, Frequency and Monetary scores
--          to eligible customers using defined thresholds.
-- Source: customer_rfm_eligible
-- Database: PostgreSQL
CREATE OR REPLACE VIEW customer_rfm_scored AS
SELECT
    customer_id,
    last_purchase_date,
    frequency,
    monetary,
    recency_days,

    CASE
        WHEN recency_days <= 18 THEN 4
        WHEN recency_days <= 51 THEN 3
        WHEN recency_days::numeric <= 142.75 THEN 2
        ELSE 1
    END AS recency_score,

    CASE
        WHEN frequency <= 1 THEN 1
        WHEN frequency <= 2 THEN 2
        WHEN frequency <= 5 THEN 3
        ELSE 4
    END AS frequency_score,

    CASE
        WHEN monetary <= 306.48 THEN 1
        WHEN monetary <= 668.57 THEN 2
        WHEN monetary <= 1660.60 THEN 3
        ELSE 4
    END AS monetary_score

FROM customer_rfm_eligible;
