CREATE DATABASE pizza_sales;
USE pizza_sales;
SHOW databases;
SELECT COUNT(*)FROM pizza_sales;
SELECT * FROM pizza_sales LIMIT 10;
SELECT SUM(total_price)AS total_revenue FROM pizza_sales;
SELECT COUNT(distinct order_id) AS total_orders from pizza_sales;
SELECT SUM(quantity) AS total_pizzas_sold from pizza_sales;
SELECT ROUND(SUM(total_price), 2) AS total_revenue FROM pizza_sales;
SELECT pizza_size,SUM(quantity) AS total_sold FROM pizza_sales GROUP BY pizza_size ORDER BY total_sold DESC;
SELECT pizza_category,SUM(quantity) AS total_pizzas_sold FROM pizza_sales GROUP BY pizza_category ORDER BY total_pizzas_sold DESC;
SELECT order_date,COUNT(distinct order_id) AS total_orders from pizza_sales GROUP BY order_date ORDER BY order_date;
SELECT MONTH(order_date) AS month_number,MONTHNAME(order_date) AS month_name,COUNT(DISTINCT order_id) AS total_orders FROM pizza_sales GROUP BY MONTH(order_date), MONTHNAME(order_date) ORDER BY month_number;
SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_revenue DESC;
SELECT
    pizza_name,
    SUM(quantity) AS total_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_sold DESC
LIMIT 5;
SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(total_price), 2) AS monthly_revenue
FROM pizza_sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_number;
SELECT
    DAYNAME(order_date) AS day_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY DAYNAME(order_date)
ORDER BY total_revenue DESC;
SELECT
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY total_orders DESC;
SELECT
    CASE
        WHEN DAYOFWEEK(order_date) IN (1, 7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY day_type;
SELECT
    ROUND(
        SUM(total_price) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM pizza_sales;
SELECT
    ROUND(
        SUM(quantity) / COUNT(DISTINCT order_id),
        2
    ) AS avg_pizzas_per_order
FROM pizza_sales;
SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT
    ROUND(
        SUM(quantity) / COUNT(DISTINCT order_id),
        2
    ) AS avg_pizzas_per_order
FROM pizza_sales;

SELECT
    pizza_name,
    SUM(quantity) AS total_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_sold ASC
LIMIT 5;

SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_revenue DESC;

SELECT
    pizza_size,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_revenue DESC;

SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(total_price), 2) AS monthly_revenue
FROM pizza_sales
GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY month_number;

SELECT
    DAYNAME(order_date) AS day_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY DAYOFWEEK(order_date), DAYNAME(order_date)
ORDER BY DAYOFWEEK(order_date);

SELECT
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY total_orders DESC;
SELECT
    pizza_category,
    pizza_size,
    SUM(quantity) AS total_pizzas_sold,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_category, pizza_size
ORDER BY pizza_category, total_pizzas_sold DESC;




