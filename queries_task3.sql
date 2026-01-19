-- Task 3: SQL Basics – Filtering, Sorting & Aggregations
-- Dataset: Superstore CSV

-- View first 10 records
SELECT * 
FROM superstore
LIMIT 10;

-- Count total number of records
SELECT COUNT(*) AS total_orders
FROM superstore;

-- Filter records where category is Technology
SELECT *
FROM superstore
WHERE category = 'Technology';

-- Sort records by highest sales
SELECT order_id, customer_name, sales
FROM superstore
ORDER BY sales DESC
LIMIT 10;

-- Aggregation: Total sales, average profit, order count by category
SELECT 
    category,
    SUM(sales) AS total_sales,
    AVG(profit) AS average_profit,
    COUNT(*) AS total_orders
FROM superstore
GROUP BY category;

-- Aggregation by region
SELECT 
    region,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- HAVING clause: categories with sales greater than 100000
SELECT 
    category,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY category
HAVING SUM(sales) > 100000;

-- BETWEEN: orders placed in year 2023
SELECT *
FROM superstore
WHERE order_date BETWEEN '2023-01-01' AND '2023-12-31';

-- LIKE: customers whose name starts with 'A'
SELECT *
FROM superstore
WHERE customer_name LIKE 'A%';

-- Top 5 customers by total spending
SELECT 
    customer_name,
    SUM(sales) AS total_spent
FROM superstore
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;
