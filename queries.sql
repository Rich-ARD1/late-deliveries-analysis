-- Late Deliveries Project: questions in SQL (SQLite; Q5 notes the MySQL change)
-- Table: orders, loaded from data/orders_clean.csv

-- Q1. How many shipped orders are late?
SELECT COUNT(*) AS orders,
       SUM(CASE WHEN real_days > promised_days THEN 1.0 ELSE 0 END) AS late_orders,
       ROUND(100 * AVG(CASE WHEN real_days > promised_days THEN 1.0 ELSE 0 END), 1) AS late_pct
FROM orders
WHERE delivery_status <> 'Shipping canceled';

-- Q2. Does the late rate change by market?
SELECT market, COUNT(*) AS orders,
       ROUND(100 * AVG(CASE WHEN real_days > promised_days THEN 1.0 ELSE 0 END), 1) AS late_pct
FROM orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY market
ORDER BY late_pct DESC;

-- Q3. Does it change by shipping mode?
SELECT shipping_mode, COUNT(*) AS orders,
       AVG(promised_days) AS promised_days,
       ROUND(AVG(real_days), 2) AS real_days,
       ROUND(100 * AVG(CASE WHEN real_days > promised_days THEN 1.0 ELSE 0 END), 1) AS late_pct,
       SUM(CASE WHEN real_days > promised_days THEN 1.0 ELSE 0 END) AS late_orders
FROM orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY shipping_mode
ORDER BY late_pct DESC;

-- Q4. How many days do orders really take?
SELECT shipping_mode, real_days, COUNT(*) AS orders
FROM orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY shipping_mode, real_days
ORDER BY shipping_mode, real_days;

-- Q5. What happens to Same Day orders through the day?
SELECT CASE WHEN CAST(strftime('%H', order_date) AS INTEGER) < 12 THEN 'Before noon' ELSE 'Noon or later' END AS ordered,
       COUNT(*) AS orders,
       ROUND(100 * AVG(CASE WHEN real_days > promised_days THEN 1.0 ELSE 0 END), 1) AS late_pct
FROM orders
WHERE delivery_status <> 'Shipping canceled' AND shipping_mode = 'Same Day'
GROUP BY ordered;

-- Q6. How much of the sales value was late?
SELECT ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(CASE WHEN real_days > promised_days THEN sales ELSE 0 END), 0) AS late_sales
FROM orders
WHERE delivery_status <> 'Shipping canceled';
