SELECT
    f.customer_id
FROM `retail-data-platform-483207.analytics.fact_sales` f
LEFT JOIN `retail-data-platform-483207.analytics.dim_customers` d
    ON f.customer_id=d.customer_id
WHERE d.customer_id IS NULL;