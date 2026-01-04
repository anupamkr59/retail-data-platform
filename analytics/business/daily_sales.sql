CREATE OR REPLACE TABLE `retail-data-platform-483207.analytics.daily_sales`
PARTITION BY sales_date
AS
SELECT
  transaction_dt AS sales_date,
  COUNT(DISTINCT transaction_id) AS total_transactions,
  SUM(quantity) AS total_quantity,
  SUM(total_amount) AS total_revenue
FROM `retail-data-platform-483207.analytics.fact_sales_clustered`
GROUP BY transaction_dt;
