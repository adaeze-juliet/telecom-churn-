**Telco Customer Churn Analysis**

 **Introduction**

Customer churn occurs when customers discontinue their subscriptions to a company’s services. This project analyzes customer churn in a telecommunications company to identify patterns and factors influencing customer retention.

The analysis was conducted using MySQL for data cleaning and analysis, Google Sheets for visualization, and GitHub for project documentation and version control.

 **Project Objectives**

* Determine the overall customer churn rate.
* Identify customer groups with high churn rates.
* Examine the relationship between contract type and churn.
* Analyze churn by payment method and internet service.
* Investigate the effect of customer tenure and senior citizen status on churn.
* Provide recommendations to improve customer retention.

 **Data Cleaning and Preparation**

Data cleaning and preparation were carried out using MySQL to ensure the dataset was accurate, consistent and suitable for analysis.

The following steps were performed:

- Checked the dataset structure and column data types.
- Checked for missing and blank values.
- Identified 11 blank values in the TotalCharges column and replaced them with 0 because the affected customers had zero tenure.
- Checked for duplicate customer IDs.
- Converted TotalCharges and MonthlyCharges into appropriate numeric data types.
- Standardized the SeniorCitizen column from 0 and 1 to No and Yes.
- Used TRIM to remove unnecessary spaces from text columns.
- Standardized contract types into Monthly, Annually and Biannually.
- Created a TenureGroup column to group customers into Short, Intermediate and Long tenure categories.

   ![Data Cleaning and preparation](./CLEANING%20DATA.png)

 **Exploratory Data Analysis (EDA)**

Exploratory Data Analysis was performed using MySQL to examine the dataset, understand customer characteristics and identify patterns related to customer churn.
The analysis explored:

* **Total number of customers**
The dataset initially contained 7,043 customer records. This analysis was carried out to establish the total customer population used for the churn investigation. The customer count provides a baseline for understanding the scale of the company’s customer base and measuring customer retention and churn.

![total customer](./total%20customer.png>)

* Customers who churned and customers who stayed.
* Overall churn rate and retention rate.
  
* **Customer churn by gender**
Customer churn was analyzed by gender to determine whether there was a significant difference in the number of male and female customers who discontinued their subscriptions.
The analysis showed that 939 female customers and 930 male customers churned. The difference was very small, indicating that gender was not a major distinguishing factor in customer churn.

![churn by gender](./churn%20by%20gender.png>)

* Customer churn by tenure group.
* Customer churn by contract type.
* Customer churn by payment method.
* Customer churn by internet service.
* Customer churn by senior citizen status.
* Average monthly charges of customers who churned and customers who stayed.

