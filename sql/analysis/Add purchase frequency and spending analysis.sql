SELECT
    frequency AS purchase_invoices,
    COUNT(*) AS customer_count,
    ROUND(AVG(monetary), 2) AS avg_customer_spending,
    ROUND(SUM(monetary), 2) AS total_customer_spending
FROM customer_rfm
GROUP BY frequency
ORDER BY frequency;
