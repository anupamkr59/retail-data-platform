CREATE OR REPLACE TABLE `retail-data-platform-483207.analytics.product_sales`
AS
SELECT
  p.product_id,
  p.product_name,
  p.category,
  COUNT(DISTINCT f.transaction_id) AS total_transactions,
  SUM(f.quantity) AS total_quantity,
  SUM(f.total_amount) AS total_revenue
FROM `retail-data-platform-483207.analytics.fact_sales_clustered` f
JOIN `retail-data-platform-483207.analytics.dim_products` p
  ON f.product_id = p.product_id
GROUP BY
  p.product_id,
  p.product_name,
  p.category;
