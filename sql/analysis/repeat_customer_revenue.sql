SELECT
    SUM(monetary) AS repeat_customer_revenue
FROM customer_rfm
WHERE frequency > 1;
