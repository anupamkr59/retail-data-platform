CREATE OR REPLACE TABLE `retail-data-platform-483207.analytics.dim_stores` AS
SELECT
  store_id,
  store_name,
  city,
  region
FROM `retail-data-platform-483207.raw.stores`;