CREATE OR REPLACE TABLE `retail-data-platform-483207.analytics.store_sales`
AS
SELECT
  s.store_id,
  s.store_name,
  s.city,
  COUNT(DISTINCT f.transaction_id) AS total_transactions,
  SUM(f.quantity) AS total_quantity,
  SUM(f.total_amount) AS total_revenue
FROM `retail-data-platform-483207.analytics.fact_sales_clustered` f
JOIN `retail-data-platform-483207.analytics.dim_stores` s
  ON f.store_id = s.store_id
GROUP BY
  s.store_id,
  s.store_name,
  s.city;
