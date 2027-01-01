# Telecom Customer Churn Analysis

## Project Overview

I analysed customer churn in a telecommunications company using Python, MySQL and Power BI. The goal was to understand customer behaviour, identify customer segments with higher churn rates and find areas where the company could improve customer retention.

## Business Problem

Customer churn can affect a company's revenue and long-term growth. This project explores which customer groups are more likely to leave and what patterns are associated with customer churn.

## Dataset

- **Source:** IBM Telco Customer Churn dataset (Kaggle).
- **Total records:** 7,043 customers.
- **Columns:** 21.
- **Target variable:** Churn (Yes/No).

## Tools and Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** MySQL
- **Data Visualization:** Power BI
- **Notebook Environment:** Google Colab

## Project Workflow

### 1. Data Cleaning – Python

- Inspected the dataset structure, data types and missing values.
- Identified whitespace-only values in the `TotalCharges` column.
- Replaced blank values with missing values and converted the column to numeric.
- Found 11 missing values belonging to customers with zero tenure.
- Checked for duplicate records and duplicate customer IDs.
- Preserved all 7,043 customer records.

### 2. Exploratory Data Analysis – Python

- Analysed the overall distribution of customer churn.
- Compared churn rates across contract types, payment methods and internet services.
- Examined customer tenure and monthly charge groups.
- Investigated the relationship between churn and additional services.
- Compared the average tenure and monthly charges of churned and retained customers.

### 3. SQL Analysis – MySQL

Used SQL to explore customer segments and identify patterns in churn.

Topics covered:

- Aggregate functions and conditional calculations.
- GROUP BY and HAVING.
- CASE statements.
- Common Table Expressions (CTEs).
- NTILE window function.
- Multi-dimensional customer segmentation.

### 4. Power BI Dashboard

Created a three-page interactive dashboard.

**Page 1 – Churn Overview**

- Customer KPIs.
- Churn by contract.
- Churn by internet service.
- Churn by tenure group.
- Churn by payment method.
- Churn by monthly charge group.

**Page 2 – Customer Deep Dive**

- Online security.
- Tech support.
- Device protection.
- Senior citizen status.
- Dependents.
- Interactive contract and internet service slicers.

**Page 3 – Customer Risk Analysis**

- Churn by tenure risk.
- Churned customers by tenure risk and monthly charge group.
- Churned customers by contract and internet service.

## Power BI Dashboard Screenshots

### Page 1 – Churn Overview
(https://github.com/AbhiiSinghRawat/Telecom_customer_churn_analysis/commit/247c42a7adfd40e3eb54f1cf9273f9b2168c99d8)


### Page 2 – Customer Deep Dive
(https://github.com/AbhiiSinghRawat/Telecom_customer_churn_analysis/commit/f167b870f56af5e47f581d429c301563771299a0)



### Page 3 – Customer Risk Analysis
(https://github.com/AbhiiSinghRawat/Telecom_customer_churn_analysis/commit/247c42a7adfd40e3eb54f1cf9273f9b2168c99d8)



## Key Findings

- The overall customer churn rate was **26.54%**.
- Month-to-month contract customers had a churn rate of **42.71%**.
- Customers with 0–12 months of tenure had a churn rate of **47.44%**.
- Electronic check customers had a churn rate of **45.29%**.
- Fiber optic customers had a churn rate of **41.89%**.
- Customers without online security had a churn rate of **41.77%**.
- Customers with month-to-month contracts, fiber optic service and electronic check had a churn rate of **60.37%**.

## Business Recommendations

Based on the patterns observed in the analysis:

1. Improve customer onboarding and engagement during the first year.
2. Investigate why month-to-month contract customers show higher churn.
3. Review pricing and service quality for higher-churn customer segments.
4. Examine the payment experience of electronic check customers.
5. Explore ways to improve the adoption of online security and technical support services.

These findings show associations between customer characteristics and churn; they do not establish that any single factor causes customers to leave.

## Project Structure

```text
telecom_customer_project/
│
├── data/
│   └── telco_churn_cleaned_conv.csv
│
├── notebooks/
│   └── customer_churn_analysis.ipynb
│
├── sql/
│   └── telco_Churn_analysis.sql
│
├── powerbi/
│   └── churn_analysis_bi.pbix
│
├── images/
│   ├── page1_churn_overview.png
│   ├── page2_deep_dive.png
│   └── page3_risk_analysis.png
│
└── README.md
```

## Conclusion

Through this project, I worked on the complete data analysis process, starting with cleaning and exploring the dataset, followed by SQL analysis and Power BI dashboard development.

The analysis helped me understand how customer segmentation and data visualization can be used to identify churn patterns and support business decisions.
