# Retail Sales Analysis

## Project Overview
This project analyzes retail sales data using SQL to identify top-performing categories, high-value customers, and peak business hours. Built in PostgreSQL, it covers the complete process from data cleaning to business-driven analysis.

---

## Business Problem
A retail store sells across three product categories but has no easy way to turn its raw transaction data into decisions. The key business questions were:
- Identify categories driving the highest revenue and order volume
- Analyze customer demographics by age and gender across categories
- Find high-value transactions and top-spending customers
- Track sales trends across months to find the best-performing periods
- Determine order volume across shifts (Morning, Afternoon, Evening) to support staffing decisions

---

## Dataset

| Attribute   | Details                             |
|-------------|--------------------------------------|
| Records     | 2,000 transactions                  |
| Time Period | Jan 2022 - Dec 2023                  |
| Categories  | Beauty, Clothing, Electronics        |
| Key Columns | transactions_id, sale_date, sale_time, customer_id, gender, age, category, quantity, price_per_unit, cogs, total_sale |

---

## Tools & Technologies

- PostgreSQL
- SQL
- Data Cleaning & Validation
- Aggregate Functions
- Window Functions
- CTEs & CASE Statements

---

## Project Structure

```bash
retail-sales-analysis-sql/
├── data/
│   └── retail_sales.csv
├── README.md
└── retail_sales_analysis.sql
```

---

## Project Workflow

### Database Setup
- Created the `retail_sales_analysis` database and `retail_sales` table
- Defined appropriate data types for each column
- Imported the raw transaction data into the table

### Data Cleaning
- Handled null and incomplete transaction records
- Checked and removed duplicate `transactions_id` entries
- Standardized `gender` and `category` values
- Validated `quantity * price_per_unit = total_sale`

### Exploratory Data Analysis
- Analyzed total revenue, orders, unique customers and unique categories
- Reviewed customer age and gender distribution
- Compared category-wise revenue, orders, and quantity sold

### Business Analysis
- Wrote 10 SQL queries to answer key business questions
- Used `SUM()`, `COUNT()`, `AVG()` for sales and customer analysis
- Applied `RANK()` to identify the best-selling month by year
- Used CTEs + `CASE` to analyze sales by time-of-day shifts

---

## Key Insights
- Electronics leads in revenue, while Clothing leads in order volume
- Evening hours drive the majority of orders, making post-5 PM the busiest period
- Beauty has the highest average customer age across categories
- Top customers contribute significantly to overall revenue
- Peak sales months vary by year, with no consistent seasonal trend
- 300+ transactions exceed ₹1,000, indicating strong high-value sales
- Gender distribution remains balanced across all categories

---

## How to Use
1. Download `retail_sales.csv` and `retail_sales_analysis.sql`
2. Create a PostgreSQL database and run the table creation script from the SQL file
3. Import the CSV into the `retail_sales` table
4. Run the queries in order — cleaning steps first, then EDA, then the business questions