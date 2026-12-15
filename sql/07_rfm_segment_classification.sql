-- Project: Customer Segmentation and Behaviour Analysis
-- Script: RFM Customer Segment Classification
-- Purpose: Assign customers to behavioural segments using
--          predefined Recency, Frequency and Monetary scores.
-- Source: customer_rfm_scored
-- Technique: CASE WHEN, subquery, GROUP BY, COUNT
-- Database: PostgreSQL
SELECT
    customer_segment,
    COUNT(*) AS customer_count
FROM (
    SELECT
        CASE
            WHEN recency_score >= 3
                 AND frequency_score >= 3
                 AND monetary_score >= 3
                THEN 'Champions'

            WHEN recency_score >= 3
                 AND frequency_score >= 3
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
    FROM customer_rfm_scored
) AS segmented_customers
GROUP BY customer_segment
ORDER BY customer_count DESC;
