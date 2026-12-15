SELECT
    customer_id,
    monetary AS total_spending,
    frequency AS purchase_invoices
FROM customer_rfm
ORDER BY monetary DESC
LIMIT 10;
