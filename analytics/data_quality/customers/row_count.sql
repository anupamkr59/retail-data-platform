SELECT
  'raw_customers' AS table_name,
  COUNT(*) AS row_count
FROM `retail-data-platform-483207.raw.customers`

UNION ALL

SELECT
  'dim_customers',
  COUNT(*)
FROM `retail-data-platform-483207.analytics.dim_customers`;
