
SELECT
    customer_id,
    frequency AS purchase_invoices,
    monetary AS total_spending
FROM customer_rfm
WHERE frequency > 1
ORDER BY frequency DESC;
