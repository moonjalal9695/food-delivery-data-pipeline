-- Gold layer: star schema (1 fact table + 3 dimension tables)
CREATE SCHEMA IF NOT EXISTS `food-delivery-de.food_gold`;

CREATE OR REPLACE TABLE `food-delivery-de.food_gold.dim_customer` AS
SELECT DISTINCT customer_id, customer_type, customer_age
FROM `food-delivery-de.food_silver.orders_clean`;

CREATE OR REPLACE TABLE `food-delivery-de.food_gold.dim_restaurant` AS
SELECT DISTINCT restaurant_id, restaurant_type,
       restaurant_primary_category, restaurant_rating
FROM `food-delivery-de.food_silver.orders_clean`;

CREATE OR REPLACE TABLE `food-delivery-de.food_gold.dim_driver` AS
SELECT DISTINCT driver_id,
       delivery_partner_experience_months, delivery_partner_rating
FROM `food-delivery-de.food_silver.orders_clean`;

CREATE OR REPLACE TABLE `food-delivery-de.food_gold.fact_orders` AS
SELECT * EXCEPT (customer_type, customer_age,
                 restaurant_type, restaurant_primary_category, restaurant_rating,
                 delivery_partner_experience_months, delivery_partner_rating)
FROM `food-delivery-de.food_silver.orders_clean`;
