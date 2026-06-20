
USE retail_sales_db;

-- SECTION 0: DATA EXPLORATION AND CLEANING
-- Before analyzing anything, I checked data quality and structure to understand what I was working with.

-- How many total transactions are in this dataset?
SELECT COUNT(*) AS total_transactions
FROM retail_sales;

-- How many unique customers made these purchases?
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales;

-- Checking for any missing/null values across all columns before running analysis, to avoid incorrect results
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL OR sale_date IS NULL 
   OR sale_time IS NULL OR customer_id IS NULL 
   OR gender IS NULL OR age IS NULL
   OR category IS NULL OR quantity IS NULL 
   OR price_per_unit IS NULL OR cogs IS NULL 
   OR total_sale IS NULL;

-- Found 10 missing age values and 3 incomplete transactions
-- (679, 746, 1225) with missing quantity/price/cogs/total_sale.
-- Decision: Retained as NULL rather than estimating, since these appear to be data logging errors, not zero-value sales.


-- SECTION 1: SALES PERFORMANCE OVERVIEW
-- Understanding what's selling, when, and identifying trends that matter for inventory and revenue planning.


-- Which product category generates the most revenue?
SELECT 
    category,
    SUM(total_sale) AS net_sale
FROM retail_sales
WHERE total_sale IS NOT NULL
GROUP BY category
ORDER BY net_sale DESC;


-- Which month performs best in each year?
SELECT sale_year, sale_month, avg_sales
FROM (
    SELECT 
        YEAR(sale_date) AS sale_year,
        MONTH(sale_date) AS sale_month,
        ROUND(AVG(total_sale), 2) AS avg_sales,
        RANK() OVER ( PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC) AS rnk
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
) t
WHERE rnk = 1;


-- Is the business growing or declining month over month?
WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(sale_date, '%Y-%m') AS month,
        SUM(total_sale) AS current_sales,
        LAG(SUM(total_sale)) OVER (ORDER BY DATE_FORMAT(sale_date, '%Y-%m')) AS previous_month
    FROM retail_sales
    WHERE total_sale IS NOT NULL
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
)
SELECT *,
    ROUND(((current_sales - previous_month) * 100) / previous_month, 2) AS mom_growth_pct
FROM monthly_sales
ORDER BY month;


-- Which transactions represent highest-value sales?
SELECT *
FROM retail_sales
WHERE total_sale > 1000
ORDER BY total_sale DESC;


-- SECTION 2: CUSTOMER BEHAVIOR ANALYSIS
-- Understanding who buys what, loyalty patterns, and demographic preferences to inform marketing strategy.


-- Who are the most valuable customers by total spend?
SELECT 
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
WHERE total_sale IS NOT NULL
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;


-- Which customers shop more than once?
SELECT 
    customer_id,
    COUNT(DISTINCT transactions_id) AS total_transactions
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(DISTINCT transactions_id) > 1
ORDER BY total_transactions DESC;


-- How many unique customers does each category attract?
SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers;


-- Does purchase behavior differ by gender across categories?
SELECT
    gender,
    category,
    COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY gender, category
ORDER BY total_transactions DESC;


-- Which category is the top choice for each gender?
WITH category_sale AS (
    SELECT 
        gender, 
        category,
        SUM(total_sale) AS total_sales,
        DENSE_RANK() OVER (PARTITION BY gender ORDER BY SUM(total_sale) DESC) AS rnk
    FROM retail_sales
    WHERE total_sale IS NOT NULL
    GROUP BY gender, category
)
SELECT gender, category, total_sales
FROM category_sale
WHERE rnk = 1;


-- What is the average age of customers buying from a specific category (e.g. Beauty)?.
SELECT 
    ROUND(AVG(age), 2) AS avg_age_beauty_customers
FROM retail_sales
WHERE age IS NOT NULL
  AND category = 'Beauty';


-- Which age group contributes the most revenue overall
SELECT
    CASE 
        WHEN age < 25 THEN 'Under 25'
        WHEN age BETWEEN 25 AND 40 THEN '25-40'
        WHEN age BETWEEN 41 AND 55 THEN '41-55'
        ELSE 'Above 55'
    END AS age_group,
    COUNT(*) AS total_purchases,
    ROUND(SUM(total_sale), 2) AS total_spent
FROM retail_sales
WHERE age IS NOT NULL AND total_sale IS NOT NULL
GROUP BY age_group
ORDER BY total_spent DESC;


-- SECTION 3: OPERATIONAL INSIGHTS
-- When do orders happen? Useful for staffing and operational planning decisions.


-- During which part of the day do most orders happen?
-- (Morning < 12, Afternoon 12-17, Evening > 17)
WITH hourly_sales AS (
    SELECT *,
        CASE
            WHEN HOUR(sale_time) < 12 THEN 'Morning'
            WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT 
    shift, 
    COUNT(*) AS number_of_orders
FROM hourly_sales
GROUP BY shift
ORDER BY number_of_orders DESC;

