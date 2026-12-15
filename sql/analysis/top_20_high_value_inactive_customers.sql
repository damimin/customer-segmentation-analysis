SELECT
    customer_id,
    last_purchase_date,
    recency_days,
    frequency,
    monetary,
    recency_score,
    monetary_score
FROM customer_rfm_scored
WHERE recency_score <= 2
  AND monetary_score >= 3
ORDER BY monetary DESC
LIMIT 20;
