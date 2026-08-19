-- Create Database
CREATE DATABASE retail_sales_analysis;

-- Create Table
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);

-- Total Rows
SELECT COUNT(*) AS total_rows
FROM retail_sales;

-- Data Check
SELECT * FROM retail_sales
LIMIT 10;

-- Missing Value Check
SELECT * 
FROM retail_sales
WHERE transactions_id IS NULL
OR sale_date IS NULL
OR sale_time IS NULL
OR customer_id IS NULL
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR quantity IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL;

-- Remove Incomplete Transactions
DELETE FROM retail_sales
WHERE quantity IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL;

-- Duplicate Check
SELECT transactions_id, COUNT(*) AS count
FROM retail_sales
GROUP BY transactions_id
HAVING COUNT(*) > 1;

-- Text Consistency Check
SELECT DISTINCT gender
FROM retail_sales;

SELECT DISTINCT category
FROM retail_sales
ORDER BY category;

-- Data Integrity Check (Quantity × Price <> Total Sale)
SELECT *
FROM retail_sales
WHERE quantity IS NOT NULL
AND price_per_unit IS NOT NULL
AND total_sale IS NOT NULL
AND quantity * price_per_unit <> total_sale;

-- EDA
-- Total Sales (Revenue)
SELECT SUM(total_sale) AS total_revenue
FROM retail_sales;

-- Total Number of Orders
SELECT COUNT(*) AS total_orders
FROM retail_sales;

-- Unique Customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;

-- Unique Categories
SELECT COUNT(DISTINCT category) AS total_categories
FROM retail_sales;

-- Date Range of Data
SELECT MIN(sale_date) AS first_sale_date,
MAX(sale_date) AS last_sale_date
FROM retail_sales;

-- Age Range of Customers
SELECT MIN(age) AS youngest_customer,
MAX(age) AS oldest_customer,
AVG(age) AS avg_age
FROM retail_sales;

-- Gender Distribution
SELECT gender, COUNT(*) AS total_customers
FROM retail_sales
GROUP BY gender;

-- Average Sale Value
SELECT AVG(total_sale) AS avg_sale_value
FROM retail_sales;

-- Total Quantity Sold (Per Category)
SELECT category, SUM(quantity) AS total_quantity_sold
FROM retail_sales
GROUP BY category
ORDER BY total_quantity_sold DESC;

-- Business Queries
-- Q1: Retrieve all columns for sales made on '2022-11-05'
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';

-- Q2: Transactions where category is 'Clothing' and quantity sold is more than 4 in the month of Nov-2022
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
AND quantity >= 4
AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';

-- Q3: Total sales (revenue) for each category
SELECT category,
SUM(total_sale) AS net_sale,
COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;

-- Q4: Average age of customers who purchased from 'Beauty' category
SELECT ROUND(AVG(age), 2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty';

-- Q5: Transactions where total_sale is greater than 1000
SELECT *
FROM retail_sales
WHERE total_sale > 1000;

-- Q6: Total number of transactions made by each gender in each category
SELECT category, gender,
COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;

-- Q7: Average sale for each month, and best selling month in each year
SELECT year, month, avg_sale
FROM (
    SELECT 
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date) 
            ORDER BY AVG(total_sale) DESC
        ) AS rnk
    FROM retail_sales
    GROUP BY 1, 2
) AS t1
WHERE rnk = 1;

-- Q8: Top 5 customers based on the highest total sales
SELECT customer_id, SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

-- Q9: Number of unique customers who purchased from each category
SELECT category,
COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;

-- Q10: Number of orders per shift (Morning <12, Afternoon 12-17, Evening >17)
WITH hourly_sale AS (
    SELECT *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT shift, COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;