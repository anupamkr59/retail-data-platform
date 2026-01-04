SELECT 
    'raw_stores' AS table_name,
    COUNT(*) AS row_count
FROM `retail-data-platform-483207.raw.stores`

UNION ALL

SELECT
    'dim_stores',
    COUNT(*)
FROM `retail-data-platform-483207.analytics.dim_stores`;