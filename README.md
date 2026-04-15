📊 SQL Sales Data Analysis Project

📌 Project Overview
This project focuses on analyzing a retail sales dataset using SQL. The goal is to clean raw data,
transform it into a structured format, and extract meaningful business insights to support data-driven decision-making.
The project simulates real-world data analyst tasks including data cleaning, transformation, and exploratory analysis.


🎯 Business Objectives
The following key business problems were addressed:
Clean and standardize raw sales data
Identify and remove duplicate transactions
Handle missing (NULL) values
Analyze customer demographics (age, gender)
Understand product category performance
Evaluate payment methods usage
Track overall sales trends


🗂️ Dataset Description
The dataset contains transactional sales data with the following columns:
transaction_id – Unique ID for each transaction
customer_id – Unique customer identifier
customer_name – Name of the customer
customer_age – Age of the customer
gender – Gender of the customer
product_id – Product identifier
product_name – Name of the product
product_category – Category of product
quantity – Number of items purchased
price – Price per item
payment_mode – Payment method used
purchase_date – Date of purchase
time_of_purchase – Time of purchase
status – Order status


🛠️ Tools & Technologies
SQL Server
T-SQL
Data Cleaning Techniques
Window Functions (ROW_NUMBER)


🔧 Data Cleaning & Transformation
Key data preprocessing steps performed:
Created a working copy of the dataset to preserve original data
Standardized gender values:
F → Female
M → Male
Standardized payment method:
cc → Credit Card
Renamed incorrect column names:
quantiy → quantity
prce → price
Identified duplicate records using ROW_NUMBER()
Removed duplicate transactions
Checked for NULL values across all columns


🧠 Key Insights
Clean and standardized data improves analysis accuracy
Duplicate transactions can significantly distort revenue analysis
Gender-based segmentation can help in targeted marketing
Payment mode analysis helps businesses optimize payment options
Structured data enables better reporting and dashboard creation


💡 Business Impact
This analysis can help businesses:
Improve data quality for decision-making
Enable personalized marketing strategies
Identify customer behavior patterns
Optimize product and payment strategies
Build dashboards for real-time insights


🚀 Conclusion
This project demonstrates strong SQL fundamentals including:
Data cleaning
Data transformation
Use of window functions
