CREATE DATABASE week2_sales_analysis;
USE week2_sales_analysis;
SELECT * FROM sales;
SELECT COUNT(*) FROM sales;
SELECT *
FROM sales
LIMIT 10;
SELECT *
FROM sales
WHERE total_price > 1000;
SELECT *
FROM sales
ORDER BY total_price DESC;
SELECT SUM(total_price) AS total_revenue
FROM sales;
SELECT AVG(total_price) AS average_order_value
FROM sales;
SELECT COUNT(*) AS total_orders
FROM sales;
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category;
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
HAVING SUM(total_price) > 10000;
SELECT
    category,
    region,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category, region
ORDER BY total_revenue DESC;
SELECT
    category,
    COUNT(*) AS total_orders
FROM sales
GROUP BY category
HAVING COUNT(*) > 10;
SELECT DISTINCT customer_name
FROM sales
LIMIT 10;
DESCRIBE sales;
SELECT COUNT(DISTINCT customer_name) AS unique_customers
FROM sales;
CREATE TABLE customers AS
SELECT DISTINCT customer_name
FROM sales;
SELECT
    s.customer_name,
    c.customer_name AS matched_customer
FROM sales s
INNER JOIN customers c
ON s.customer_name = c.customer_name;
SELECT
    s.customer_name,
    c.customer_name AS matched_customer
FROM sales s
LEFT JOIN customers c
ON s.customer_name = c.customer_name;
SELECT
    s.customer_name,
    c.customer_name AS matched_customer
FROM sales s
RIGHT JOIN customers c
ON s.customer_name = c.customer_name;
SELECT
    s.customer_name,
    c.customer_name AS matched_customer
FROM sales s
RIGHT JOIN customers c
ON s.customer_name = c.customer_name;
SELECT *
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
);
SELECT *
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
);
SELECT *
FROM sales
WHERE total_price < (
    SELECT AVG(total_price)
    FROM sales
);
SELECT customer_name, total_price
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
);
SELECT
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 5000 THEN 'High'
        WHEN total_price >= 2000 THEN 'Medium'
        ELSE 'Low'
    END AS order_category
FROM sales;
SELECT
    product_name,
    quantity,
    CASE
        WHEN quantity >= 5 THEN 'High Quantity'
        WHEN quantity >= 3 THEN 'Medium Quantity'
        ELSE 'Low Quantity'
    END AS quantity_category
FROM sales;
SELECT
    customer_name,
    SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;
SELECT
    customer_name,
    COUNT(*) AS total_orders
FROM sales
GROUP BY customer_name
ORDER BY total_orders DESC;
SELECT
    customer_name,
    AVG(total_price) AS average_spending
FROM sales
GROUP BY customer_name
ORDER BY average_spending DESC;
SELECT
    AVG(total_price) AS average_order_value
FROM sales;
SELECT
    category,
    AVG(total_price) AS average_order_value
FROM sales
GROUP BY category
ORDER BY average_order_value DESC;
SELECT
    region,
    AVG(total_price) AS average_order_value
FROM sales
GROUP BY region
ORDER BY average_order_value DESC;
SELECT
    product_name,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5;
SELECT
    region,
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY region, category
ORDER BY total_revenue DESC;
SELECT
    category,
    AVG(total_price) AS average_order_value
FROM sales
GROUP BY category
HAVING AVG(total_price) > 2000;
SELECT
    category,
    MAX(total_price) AS highest_sale
FROM sales
GROUP BY category;