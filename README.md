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

![total customers](./total%20customers.png)

* **Customers who churned(churn rate) and customers who stayed(retention rate)**
The analysis showed that 1,869 customers (26.54%) churned, while 5,174 customers (73.46%) stayed with the company. This indicates that although most customers remained subscribed, the company still experienced a significant level of customer loss. The findings highlight the importance of identifying factors contributing to churn and developing effective customer retention strategies.

![churned vs stayed](./churned%20vs%20stayed.png)
  
* **Customer churn by gender**
Customer churn was analyzed by gender to determine whether there was a significant difference in the number of male and female customers who discontinued their subscriptions.
The analysis showed that 939 female customers and 930 male customers churned. The difference was very small, indicating that gender was not a major distinguishing factor in customer churn.

![churn by gender.png](./churn%20by%20gender.png)

* **Customer churn by tenure group**
The analysis revealed that customers in the short-tenure group (0–12 months) recorded the highest churn rate while  the long-tenure group (25 months and above) had the lowest churn rate.
This shows that customers are more likely to leave during their early months with the company. Therefore, improving customer onboarding and engagement during the early stages of subscription could help reduce customer churn.

  ![tenure group](./tenure%20group.png)
  
* Customer churn by contract type.
* Customer churn by payment method.
* Customer churn by internet service.
* Customer churn by senior citizen status.
* Average monthly charges of customers who churned and customers who stayed.

