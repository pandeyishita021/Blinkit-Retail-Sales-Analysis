# Blinkit-Retail-Sales-Analysis

#Project Overview
Retail companies generate massive volumes of transactional data every day. However, raw sales data alone provides limited value without proper analysis.
This project analyzes a Blinkit retail sales dataset using **MySQL** to extract meaningful business insights. It demonstrates an end-to-end SQL analytics workflow, including data cleaning, KPI reporting, aggregation, window functions, conditional analysis, and business reporting.

The project simulates real-world business scenarios that a Data Analyst might encounter in the retail and e-commerce industry.

# Business Problem
The objective of this project is to answer key business questions such as:
- Which products generate the highest sales?
- Which outlet types perform the best?
- How does outlet size influence revenue?
- Which locations contribute the highest sales?
- What is the average customer rating?
- Which product categories perform best?
- How do Low Fat and Regular products compare?
- Which outlets should receive greater inventory investment?

#  Dataset
The dataset contains retail sales information including:
- Product Details
- Item Type
- Item Fat Content
- Outlet Type
- Outlet Size
- Outlet Location
- Outlet Establishment Year
- Total Sales
- Ratings
- 
#  Data Cleaning
Before analysis, inconsistent values were standardized using SQL.

Cleaning tasks included:
- Correcting inconsistent Fat Content labels
- Standardizing categorical values
- Removing duplicate category representations
- Preparing clean data for reporting

# Business KPIs
The project calculates several business metrics including:
- Total Sales
- Average Sales
- Number of Products
- Average Customer Rating
- Sales by Outlet
- Sales by Product Category
- Sales by Outlet Size
- Sales Percentage
- Sales by Outlet Type
- Sales by Outlet Location

#  SQL Concepts Demonstrated

### Data Retrieval
- SELECT
- WHERE
- ORDER BY
- LIMIT

### Data Cleaning
- UPDATE
- CASE WHEN
- SQL Safe Updates

### Aggregation
- SUM()
- AVG()
- COUNT()

### Grouping
- GROUP BY

### Conditional Aggregation
- CASE WHEN
- Conditional SUM()

### Window Functions
- OVER()

### Reporting
- CAST()
- Percentage Calculations
- Business KPI Reporting

#  Business Questions Solved
The project answers business questions such as:
- Total company sales
- Average product sales
- Number of products sold
- Average customer rating
- Sales by Fat Content
- Sales by Item Type
- Top-selling Item Categories
- Sales by Outlet Size
- Sales by Outlet Location
- Sales by Outlet Establishment Year
- Percentage contribution of each Outlet Size
- Sales by Outlet Type
- Conditional comparison of Low Fat vs Regular products

#  Key Insights
- Certain item categories contribute significantly more revenue than others.
- Outlet size has a measurable impact on overall sales performance.
- Outlet location influences sales distribution.
- Product fat content shows varying sales trends across locations.
- Customer ratings remain consistently high across product categories.
- Conditional aggregation simplifies comparative business reporting.
