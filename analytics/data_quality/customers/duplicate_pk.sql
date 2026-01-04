SELECT
    customer_id,
    COUNT(*) AS record_count
FROM `retail-data-platform-483207.analytics.dim_customers`
GROUP BY customer_id
HAVING Count(*) > 1;