SELECT
    product_id,
    COUNT(*) AS record_count
FROM `retail-data-platform-483207.analytics.dim_products`
GROUP BY product_id
HAVING Count(*) > 1;