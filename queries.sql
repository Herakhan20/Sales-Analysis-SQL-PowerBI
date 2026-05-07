-- Total Sales
SELECT SUM(sales) AS total_sales
FROM orders;

-- Region Wise Sales
SELECT region, SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- Top 5 Customers
SELECT customer, SUM(sales) AS total_sales
FROM orders
GROUP BY customer
ORDER BY total_sales DESC
LIMIT 5;

-- Monthly Sales Trend
SELECT MONTH(order_date) AS month,
SUM(sales) AS total_sales
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month;

-- Category Wise Sales
SELECT category, SUM(sales) AS total_sales
FROM orders
GROUP BY category;