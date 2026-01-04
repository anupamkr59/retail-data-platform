SELECT
    f.store_id
FROM `retail-data-platform-483207.analytics.fact_sales` f
LEFT JOIN `retail-data-platform-483207.analytics.dim_stores` d
    ON f.store_id=d.store_id
WHERE d.store_id IS NULL;