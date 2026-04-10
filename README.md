Amazon Sales Data Analysis (End-to-End Analytics Project)
Project Overview:

This project performs an end-to-end data analytics workflow on Amazon sales data to identify key revenue drivers, customer purchasing behavior, and seasonal demand patterns.

The analysis combines SQL-based data exploration and transformation with an interactive Power BI dashboard to generate actionable business insights.

The goal of this project is to demonstrate a complete analytics pipeline — from raw data preparation to insight-driven visualization.



Project Workflow

The project follows a typical data analytics lifecycle:

Raw Dataset
↓
Data Quality Checks
↓
Data Transformation
↓
Exploratory Data Analysis (SQL)
↓
Business Insights
↓
Interactive Dashboard (Power BI)



Dataset Description

The dataset contains Amazon-style transactional sales data with fields such as:

Order ID
Order Date
Product ID
Product Category
Price
Discount Percentage
Quantity Sold
Customer Region
Payment Method
Customer Rating

These attributes allow analysis of sales performance, pricing behavior, customer satisfaction, and regional demand patterns.



Data Quality Validation

Before performing analysis, several data validation checks were conducted to ensure dataset reliability.

Checks performed
Duplicate record detection using window functions
NULL value checks across all fields
Blank value verification
Date format standardization

Result:

Dataset confirmed to be clean and analysis-ready.



File used:

Data Quality check.sql
Data Transformation

Several analytical fields were derived to support deeper analysis.

Calculated Fields

Final Price

final_price = price - (price * discount_percent / 100)

Revenue

revenue = final_price * quantity_sold

Season Classification

Sales were categorized into:

Summer
Festive
Winter
Regular

Rating Labels

Customer ratings were categorized into:

Excellent
Good
Average
Poor
Bad

These transformations enabled business-level analysis of pricing strategies and seasonal demand.

Exploratory Data Analysis (SQL)

Extensive SQL analysis was performed to uncover trends in sales performance.

Analysis included:

Revenue by product category
Revenue by region
Seasonal demand patterns
Customer rating distribution
Discount impact on product sales
Monthly revenue trends
Revenue contribution by category

SQL scripts used:

EDA_AMAZON_SALES.sql
Key Insights
Top Revenue Category

Beauty products generated the highest overall revenue and sales volume, indicating strong demand and high product turnover.

High-Value Purchases

Home & Kitchen products produced the highest average revenue per order, suggesting premium purchase behavior.

Regional Performance

The Middle East region contributed the highest revenue, with strong demand particularly for books.

Seasonal Demand

Beauty products dominated summer season sales, highlighting the presence of seasonal demand patterns.

Discount Dependency

Analysis revealed that several high-volume products rely heavily on discount-driven sales strategies, especially within the Beauty category.

Customer Satisfaction Insight

Interestingly, lower-rated products were still selling in higher quantities, suggesting that pricing and discounting influence purchasing decisions more strongly than ratings.

Power BI Dashboard

An interactive dashboard was developed using Microsoft Power BI to visualize the analytical insights.

Dashboard Features
KPI summary (Revenue, Orders, Quantity Sold, Ratings)
Monthly revenue trend analysis
Revenue by product category
Revenue by region
Revenue by seasonal demand
Interactive payment method filtering

The dashboard allows dynamic exploration of sales performance across multiple dimensions.

Business Value

This analysis highlights several important business implications:

Revenue concentration risk in certain categories
Discount-driven purchasing behavior
Region-specific demand patterns
Seasonal demand variations
Customer satisfaction gaps in high-selling products

These insights can support pricing optimization, regional marketing strategies, and product positioning decisions.

Tools & Technologies
SQL (MySQL)
Microsoft Power BI
Data Visualization
Exploratory Data Analysis
Project Files
Amazon_calculated_sales_record.csv → Dataset
Data Quality check.sql → Data validation queries
EDA_AMAZON_SALES.sql → SQL analysis queries
Amazon_Sales_EDA_Report.docx → Analytical insights report
Amazon_sales_dashboard.pbix → Power BI dashboard
README.md → Project documentation
Project Skills Demonstrated
Data Cleaning & Validation
Exploratory Data Analysis
SQL Query Optimization
Feature Engineering
Business Insight Generation
Dashboard Design
Data Storytelling
Future Improvements

Potential future extensions include:

Sales forecasting using time-series analysis
Customer segmentation modeling
Profitability analysis
Recommendation system development
Author

Gagan Charyulu

Data Analytics | SQL | Power BI | Business Intelligence
