CREATE OR REPLACE TABLE `retail-data-platform-483207.analytics.dim_products` AS
SELECT 
  product_id,
  product_name,
  category,
  price
FROM `retail-data-platform-483207.raw.products`;