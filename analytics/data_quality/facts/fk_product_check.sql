SELECT
    f.product_id
FROM `retail-data-platform-483207.analytics.fact_sales` f
LEFT JOIN `retail-data-platform-483207.analytics.dim_products` d
    ON f.product_id=d.product_id
WHERE d.product_id IS NULL;