-- Project: Customer Segmentation and Behaviour Analysis
-- Script: Final Customer RFM Segmentation View
-- Purpose: Create a customer-level view containing RFM
--          metrics, scores and behavioural segment labels.
-- Source: customer_rfm_final
-- Technique: CASE WHEN
-- Database: PostgreSQL
CREATE OR REPLACE VIEW customer_rfm_segments AS
SELECT
    customer_id,
    last_purchase_date,
    frequency,
    monetary,
    recency_days,
    recency_score,
    frequency_score,
    monetary_score,
    rfm_score,
    rfm_total_score,
    CASE
        WHEN recency_score >= 3
             AND frequency_score >= 3
             AND monetary_score >= 3
            THEN 'Champions'

        WHEN recency_score >= 3
             AND frequency_score = 3
             AND monetary_score <= 2
            THEN 'Recent Frequent Customers'

        WHEN frequency_score = 4
             AND recency_score >= 2
            THEN 'Loyal Customers'

        WHEN recency_score >= 3
             AND frequency_score <= 2
            THEN 'Potential Loyalists'

        WHEN recency_score <= 2
             AND frequency_score >= 3
            THEN 'At Risk'

        WHEN recency_score <= 2
             AND frequency_score <= 2
            THEN 'Hibernating'

        ELSE 'Other'
    END AS customer_segment
FROM customer_rfm_final;
