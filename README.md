# Restaurant Sales Analytics

## Project Overview
This project analyses 100,000 restaurant orders using MySQL to understand sales performance, profitability, customer behaviour and operational efficiency.

The project uses three connected synthetic datasets covering the years 2024 and 2025.

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Dataset Information

| Dataset | Description |
|---|---|
| restaurant_sales.csv | 100,000 order records |
| customers.csv | Customer information |
| restaurants.csv | 80 restaurants |

## Project Objectives
- Analyse revenue and profitability.
- Identify top-performing restaurants.
- Analyse cuisine-wise and city-wise revenue.
- Track monthly revenue trends.
- Understand customer segments.
- Analyse payment methods and order channels.
- Evaluate operational performance.

## Data Cleaning and Validation
- Imported three CSV datasets into MySQL.
- Converted order dates into DATE format.
- Checked duplicate order IDs.
- Checked missing values in key columns.
- Combined three tables using INNER JOIN.
- Validated 100,000 unique orders after joining.

## SQL Functions and Concepts Used
- CREATE DATABASE
- USE
- ALTER TABLE
- SELECT
- WHERE
- AND
- INNER JOIN
- GROUP BY
- HAVING
- ORDER BY
- LIMIT
- DISTINCT
- COUNT
- SUM
- AVG
- ROUND
- CASE WHEN
- NULLIF
- YEAR
- MONTH
- Table Aliases

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | INR 8.12 Crore |
| Total Profit | INR 2.71 Crore |
| Total Orders | 100,000 |
| Unique Customers | 9,000 |
| Average Order Value | INR 864.52 |
| Profit Margin | 33.38% |
| Completed Orders | 93,888 |
| Cancelled Orders | 6,112 |
| Cancellation Rate | 6.11% |
| Average Customer Rating | 2.85 |
| Average Delivery Time | 44.98 Minutes |

Financial KPIs are based on completed orders.

## Business Analysis
- Restaurant-wise revenue and profit analysis
- Cuisine-wise revenue analysis
- City-wise revenue analysis
- Monthly revenue trends
- Payment method analysis
- Customer segment analysis
- Order channel analysis
- Order status analysis
- Delivery performance analysis

## Key Business Insights
- Urban Kitchen - Patna generated the highest revenue and profit.
- Biryani was the highest revenue-generating cuisine.
- Patna recorded the highest total revenue among restaurant cities.
- October 2025 recorded the highest monthly revenue.
- UPI generated the highest revenue among payment methods.
- Regular customers contributed approximately 65.46% of total revenue.
- Delivery was the highest revenue-generating order channel.
- The average delivery time was 44.98 minutes.
- The average customer rating was 2.85.

## Business Recommendations
- Investigate opportunities to improve low-performing cuisines.
- Focus on customer retention and loyalty programmes.
- Review delivery operations to reduce delivery time.
- Investigate the reasons behind order cancellations.
- Analyse customer feedback to improve service quality.

## Project Files
- restaurant_sales.csv
- customers.csv
- restaurants.csv
- restaurant_sales_analysis.sql
- README.md

## Conclusion
This project demonstrates practical SQL skills in data cleaning, table joins, KPI reporting, sales analysis and business decision support.

The dataset is synthetic and was used for educational and portfolio purposes.

## Author
Md Ali Rahmani
