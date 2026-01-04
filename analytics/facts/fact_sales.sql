CREATE TABLE `retail-data-platform-483207.analytics.fact_sales`
PARTITION BY transaction_dt
CLUSTER BY customer_id, product_id, store_id
AS
SELECT
  transaction_id,
  transaction_date,
  PARSE_DATE('%Y-%m-%d', transaction_date) AS transaction_dt,
  customer_id,
  product_id,
  store_id,
  quantity,
  total_amount
FROM `retail-data-platform-483207.raw.transactions`;
