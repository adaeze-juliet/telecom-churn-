**Telco Customer Churn Analysis**

1. **Introduction**

Customer churn occurs when customers discontinue their subscriptions to a company’s services. This project analyzes customer churn in a telecommunications company to identify patterns and factors influencing customer retention.

The analysis was conducted using MySQL for data cleaning and analysis, Google Sheets for visualization, and GitHub for project documentation and version control.

2. **Project Objectives**

* Determine the overall customer churn rate.
* Identify customer groups with high churn rates.
* Examine the relationship between contract type and churn.
* Analyze churn by payment method and internet service.
* Investigate the effect of customer tenure and senior citizen status on churn.
* Provide recommendations to improve customer retention.

3. Data Cleaning and Preparation

Data cleaning and preparation were carried out using MySQL to ensure the dataset was accurate, consistent and suitable for analysis.

The following steps were performed:

1. Checked the dataset structure and column data types.
2. Checked for missing and blank values.
3. Identified 11 blank values in the TotalCharges column and replaced them with 0 because the affected customers had zero tenure.
4. Checked for duplicate customer IDs.
5. Converted TotalCharges and MonthlyCharges into appropriate numeric data types.
6. Standardized the SeniorCitizen column from 0 and 1 to No and Yes.
7. Used TRIM to remove unnecessary spaces from text columns.
8. Standardized contract types into Monthly, Annually and Biannually.
9. Created a TenureGroup column to group customers into Short, Intermediate and Long tenure categories.

   ![Data Cleaning and preparation](./CLEANING%20DATA.png)
