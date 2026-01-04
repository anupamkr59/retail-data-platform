CREATE OR REPLACE TABLE `retail-data-platform-483207.analytics.dim_customers` AS
SELECT
    customer_id,
    customer_name,
    email,
    city,
    signup_date
FROM `retail-data-platform-483207.raw.customers`;