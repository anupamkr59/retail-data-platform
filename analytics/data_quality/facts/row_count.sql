SELECT 
    'raw_transactions' as table_name,
    count(*) as row_count
FROM `retail-data-platform-483207.raw.transactions`

UNION ALL

SELECT
    'fact_sales',
    count(*)
FROM `retail-data-platform-483207.analytics.fact_sales`;
    