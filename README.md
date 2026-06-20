# Retail Sales Analysis using SQL

## Project Overview

Analyzed 2,000 retail transactions using MySQL to uncover sales trends, customer behavior, and operational insights across Beauty, Clothing, and Electronics categories.

## Dataset

- Source: Retail Sales dataset shared by Najir Hossain (Zero Analyst)
- 2,000 transactions
- 155 unique customers
- 3 product categories (Beauty, Clothing, Electronics)

## Tools Used

- MySQL
- MySQL Workbench

## SQL Skills Demonstrated

- Aggregate Functions
- GROUP BY & HAVING
- CASE Statements
- Common Table Expressions (CTEs)
- Window Functions (RANK, DENSE_RANK, LAG)
- Date Functions

## Data Cleaning

- Retained 10 missing age values as NULL to avoid introducing demographic bias.
- Identified 3 incomplete transactions with missing quantity, price, COGS, and total sales values.
- Excluded incomplete transactions from revenue-based calculations.
- Converted imported text fields to appropriate INT, DECIMAL, and DATE data types.

## Analysis Performed

### Sales Performance

- Category-wise revenue analysis
- Month-over-month sales growth analysis
- High-value transaction analysis

### Customer Behavior

- Top-spending customers
- Repeat customer analysis
- Gender-based category preferences
- Age-group revenue contribution

### Operational Insights

- Shift-wise order distribution

## Key Insights

| Insight | Finding |
|----------|----------|
| Top Revenue Category | Electronics generated Rs 313,810 in revenue |
| Highest Spending Age Group | Customers aged 25–55 contributed over 60% of total sales |
| Busiest Shift | Evening recorded 1,062 orders, nearly twice the morning volume |
| Gender Preference | Female customers preferred Clothing, while Male customers preferred Electronics |
| Customer Concentration | Top 5 customers spent between Rs 23.5K and Rs 38.4K each |

## Recommendations

1. Increase staffing during evening hours to match customer demand.
2. Run gender-targeted marketing campaigns based on category preferences.
3. Focus retention efforts on high-value repeat customers.

## Project Files

- RETAIL_SALES_ANALYSIS.sql
- retail_sales.csv

## Sample Outputs

### Category Revenue Analysis

![Category Revenue](screenshots/category_revenue.png)

### Month-over-Month Sales Growth

![Monthly Growth](screenshots/monthly_growth.png)

### Shift-wise Order Distribution

![Shift Distribution](screenshots/shift_distribution.png)

### Top Customers

![Top Customers](screenshots/top_customers.png)


## Acknowledgements

Dataset sourced from the public Retail Sales Analysis SQL Project shared by Najir Hossain (Zero Analyst).

