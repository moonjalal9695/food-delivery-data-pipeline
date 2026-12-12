-- Q1: Average delivery time by traffic level (completed orders only)
SELECT traffic_level,
       COUNT(*) AS orders,
       ROUND(AVG(actual_delivery_time_minutes), 1) AS avg_minutes
FROM `food-delivery-de.food_silver.orders_clean`
WHERE order_status = 'Completed'
GROUP BY traffic_level
ORDER BY avg_minutes;

-- Q2: Cancellation rate by customer type
SELECT customer_type,
       COUNT(*) AS total_orders,
       COUNTIF(order_status = 'Cancelled') AS cancelled,
       ROUND(100 * COUNTIF(order_status = 'Cancelled') / COUNT(*), 2) AS cancel_rate_pct
FROM `food-delivery-de.food_silver.orders_clean`
GROUP BY customer_type
ORDER BY cancel_rate_pct DESC;

-- Q3: Late delivery rate by restaurant category
SELECT r.restaurant_primary_category AS category,
       COUNT(*) AS orders,
       SUM(f.late_delivery) AS late_orders,
       ROUND(100 * AVG(f.late_delivery), 2) AS late_rate_pct
FROM `food-delivery-de.food_gold.fact_orders` AS f
JOIN `food-delivery-de.food_gold.dim_restaurant` AS r
  ON f.restaurant_id = r.restaurant_id
WHERE f.order_status = 'Completed'
GROUP BY category
ORDER BY late_rate_pct DESC;
