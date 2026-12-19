-- SQL Aggregate Functions | MySQL / DBeaver
CREATE TABLE IF NOT EXISTS sales_aggregate_practice (id INT PRIMARY KEY, category VARCHAR(30), amount DECIMAL(10,2));
DELETE FROM sales_aggregate_practice;
INSERT INTO sales_aggregate_practice VALUES (1,'Electronics',12000),(2,'Clothing',2500),(3,'Electronics',8000),(4,'Grocery',1500),(5,'Clothing',3500),(6,'Grocery',2000);
-- Overall sales metrics
SELECT COUNT(*) AS orders, SUM(amount) AS total_sales, AVG(amount) AS average_sales, MIN(amount) AS minimum_sale, MAX(amount) AS maximum_sale FROM sales_aggregate_practice;
-- Category-wise sales
SELECT category, COUNT(*) AS orders, SUM(amount) AS total_sales FROM sales_aggregate_practice GROUP BY category;
-- Average sales by category
SELECT category, ROUND(AVG(amount),2) AS average_sales FROM sales_aggregate_practice GROUP BY category;
-- Filter rows before grouping
SELECT category, SUM(amount) AS total_sales FROM sales_aggregate_practice WHERE amount>=2000 GROUP BY category;
-- Filter groups after aggregation
SELECT category, SUM(amount) AS total_sales FROM sales_aggregate_practice GROUP BY category HAVING SUM(amount)>5000 ORDER BY total_sales DESC;
