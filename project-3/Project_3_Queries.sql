-- SQLite. The companion notebook loads the orders table from the private CSV.
-- Values represent recorded order amounts, not revenue; currency is unspecified.

-- 1. How many orders are we analyzing?
SELECT COUNT(*) AS order_count,
       ROUND(SUM(recorded_cents) / 100.0, 2) AS total_recorded_value,
       ROUND(AVG(recorded_cents) / 100.0, 2) AS avg_recorded_order_value
FROM orders;

-- 2. What do delivered orders look like?
SELECT COUNT(*) AS delivered_orders,
       ROUND(SUM(recorded_cents) / 100.0, 2) AS recorded_delivered_value,
       ROUND(AVG(recorded_cents) / 100.0, 2) AS avg_delivered_order_value
FROM orders
WHERE order_status = 'Delivered';

-- 3. How are orders split by status?
SELECT order_status,
       COUNT(*) AS order_count,
       ROUND(SUM(recorded_cents) / 100.0, 2) AS total_recorded_value,
       ROUND(AVG(recorded_cents) / 100.0, 2) AS avg_recorded_order_value
FROM orders
GROUP BY order_status
ORDER BY order_count DESC, order_status;

-- 4. Which three months had the highest recorded order value?
SELECT substr(order_date, 1, 7) AS month,
       COUNT(*) AS order_count,
       ROUND(SUM(recorded_cents) / 100.0, 2) AS total_recorded_value
FROM orders
GROUP BY substr(order_date, 1, 7)
ORDER BY SUM(recorded_cents) DESC, month
LIMIT 3;
