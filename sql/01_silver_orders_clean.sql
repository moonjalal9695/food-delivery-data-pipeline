-- Silver layer: fix data types, keep NULLs for cancelled orders
CREATE SCHEMA IF NOT EXISTS `food-delivery-de.food_silver`;

CREATE OR REPLACE TABLE `food-delivery-de.food_silver.orders_clean` AS
SELECT
  * EXCEPT (order_timestamp, order_date, is_weekend,
            actual_delivery_time_minutes, late_delivery),
  CAST(order_timestamp AS TIMESTAMP)          AS order_ts,
  CAST(order_date AS DATE)                    AS order_date,
  is_weekend = 1                              AS is_weekend,
  CAST(actual_delivery_time_minutes AS INT64) AS actual_delivery_time_minutes,
  CAST(late_delivery AS INT64)                AS late_delivery
FROM `food-delivery-de.food_bronze.orders_raw`;
