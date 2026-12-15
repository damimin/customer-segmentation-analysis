WITH at_risk_threshold AS (
    SELECT
        PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY monetary) AS q3
    FROM public.customer_rfm_segments
    WHERE customer_segment = 'At Risk'
)
SELECT
    COUNT(*) AS high_value_at_risk_customers,
    ROUND(SUM(monetary)::numeric, 2) AS combined_historical_value,
    ROUND(AVG(monetary)::numeric, 2) AS average_monetary_value,
    ROUND(MIN(monetary)::numeric, 2) AS minimum_monetary_value,
    ROUND(MAX(monetary)::numeric, 2) AS maximum_monetary_value
FROM public.customer_rfm_segments
WHERE customer_segment = 'At Risk'
  AND monetary >= (SELECT q3 FROM at_risk_threshold);
