-- Script: Final RFM Score Construction
-- Purpose: Combine individual RFM scores into a score pattern
--          and an overall numerical score.
-- Source: customer_rfm_scored
-- Database: PostgreSQL

CREATE OR REPLACE VIEW customer_rfm_final AS
SELECT
    customer_id,
    last_purchase_date,
    frequency,
    monetary,
    recency_days,
    recency_score,
    frequency_score,
    monetary_score,
    CONCAT(recency_score, frequency_score, monetary_score)
        AS rfm_score,
    recency_score + frequency_score + monetary_score
        AS rfm_total_score
FROM customer_rfm_scored;
