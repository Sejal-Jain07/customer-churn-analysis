
# Customer Churn Analysis

## Project Overview
This project analyses customer data to understand customer churn behaviour and identify the factors that influence customers to discontinue a telecom service.

The objective is to identify churn patterns, understand customer characteristics, and generate actionable insights that can help improve customer retention.

## Tools & Technologies
- **Python:** Pandas, NumPy, Data Cleaning and Exploratory Data Analysis
- **SQL Server:** Data validation and customer churn analysis
- **Power BI:** Data modelling, DAX measures, and interactive dashboard
- **Dataset:** Telco Customer Churn

## Dataset Information
The project uses the Telco Customer Churn dataset, containing 7,043 customer records and 21 columns.

The dataset includes:
- Customer ID
- Gender
- Senior citizen status
- Partner and dependent information
- Tenure
- Internet and phone services
- Contract type
- Payment method
- Monthly charges
- Total charges
- Churn status

## Project Workflow

### 1. Python – Data Cleaning and EDA
- Inspected the dataset structure and data types.
- Identified missing and inconsistent values.
- Converted TotalCharges into a numeric data type.
- Handled 11 blank TotalCharges values.
- Explored customer tenure, monthly charges, and total charges.
- Analysed data quality and potential outliers.

### 2. SQL Server – Data Analysis
- Imported and validated the cleaned dataset.
- Analysed customer churn patterns.
- Examined customer characteristics and service usage.
- Identified customer segments that may require retention attention.

### 3. Power BI – Dashboard Development
- Connected Power BI to the customer churn dataset.
- Created data relationships and DAX measures.
- Designed an interactive dashboard to visualise customer churn patterns and key business metrics.

## Key Business Objectives
- Understand customer churn behaviour.
- Identify customer segments with higher churn risk.
- Analyse the relationship between tenure, contract type, and churn.
- Understand how pricing and service usage relate to customer retention.
- Support data-driven customer retention strategies.

## Project Files
- `python/` – Python script for data cleaning and analysis.
- `sql/` – SQL queries for customer churn analysis.
- `power-bi/` – Power BI dashboard.
- `documentation/` – Detailed project documentation.

## Conclusion
This project demonstrates an end-to-end data analytics workflow using Python, SQL Server, and Power BI. It focuses on understanding customer churn behaviour and generating insights that can support better customer retention decisions.
