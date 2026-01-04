SELECT
  'raw_products' AS table_name,
  COUNT(*) AS row_count
FROM `retail-data-platform-483207.raw.poducts`

UNION ALL

SELECT
  'dim_products',
  COUNT(*)
FROM `retail-data-platform-483207.analytics.dim_products`;