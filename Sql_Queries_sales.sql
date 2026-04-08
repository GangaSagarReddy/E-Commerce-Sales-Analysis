-- Total Revenue
SELECT SUM(price) AS total_revenue FROM sales;

-- Monthly Sales
SELECT month, SUM(price) AS revenue
FROM sales
GROUP BY month;

-- Top Categories
SELECT product_category_name, SUM(price) AS revenue
FROM sales
GROUP BY product_category_name
ORDER BY revenue DESC
LIMIT 10;

-- State Sales
SELECT customer_state, SUM(price) AS revenue
FROM sales
GROUP BY customer_state
ORDER BY revenue DESC;