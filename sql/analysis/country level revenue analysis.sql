-- Purpose: Analyse country-level customer counts,
-- gross sales and average gross sales per customer.
-- Dataset: Cleaned Online Retail transactions.
SELECT
    country,
    COUNT(DISTINCT customer_id) AS customer_count,
    ROUND(SUM(line_revenue)::numeric, 2) AS total_gross_sales,
    ROUND(
        SUM(line_revenue)::numeric
        / NULLIF(COUNT(DISTINCT customer_id), 0),
        2
    ) AS gross_sales_per_customer
FROM public.cleaned_transactions
WHERE transaction_type = 'Sale'
  AND customer_id IS NOT NULL
GROUP BY country
ORDER BY total_gross_sales DESC;
