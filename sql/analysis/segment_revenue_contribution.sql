SELECT
    customer_segment,
    ROUND(SUM(monetary)::numeric, 2) AS gross_sales
FROM public.customer_rfm_segments
GROUP BY customer_segment
ORDER BY gross_sales DESC;
