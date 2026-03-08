# Retail Sales & Profitability Analysis (SQL Project)

Author: Shahil Acharya

## Project Overview
This project analyzes retail sales performance using SQL. The dataset contains order-level transaction data including sales, profit, region, product category, and customer information.

The goal of the analysis is to identify:

- Overall company performance
- Regional profitability trends
- Top and bottom performing regions
- Category-level profitability
- Customer-level revenue and losses

## Dataset
The dataset contains sales transaction records with fields such as:

- Order ID
- Order Date
- Customer Name
- Region
- Category
- Sub-Category
- Sales
- Profit

## Key Analysis

### 1. Company Performance
Calculated total revenue, total profit, and profit margin.

Output file:A1_overview.csv

### 2. Regional Performance
Analyzed revenue and profitability by region.

Output file:B1_region_performance.csv

### 3. Top & Bottom Regions
Identified the most profitable and least profitable regions.

Output files:B2_top_regions_profit.csv
B3_bottom_regions_profit.csv


### 4. Category Performance
Analyzed sales and profit margin by product category.

Output files:C1_category_performance.csv
C2_table_margin_analysis.csv
C3_tables_by_region.csv

### 5. Customer Analysis
Identified top revenue customers and customers generating losses.

Output files:D1_top_customers.csv
D2_loss_customers.csv


## Tools Used

- SQL (SQLite)
- DB Browser for SQLite
- Excel (CSV exports)

## Key Insights

- Some regions generate high revenue but low profit margin.
- Certain customers consistently generate negative profit.
- Product categories vary significantly in profitability.

## Files Included

- sales_analysis.db → database
- retail_sales_analysis.sql → SQL queries
- CSV files → analysis outputs

## How to Run the Project

1. Download the repository.
2. Open the database file `sales_analysis.db` using DB Browser for SQLite.
3. Open the SQL script `retail_sales_analysis.sql`.
4. Execute queries to reproduce the analysis.
