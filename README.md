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
  
* **Customer churn by contract type**
  
 The analysis showed that customers on monthly contracts had the highest churn rate of 42.71%. Customers on annual contracts had a churn rate of 11.27%, while customers on biannual contracts had the lowest churn rate of 2.83%. This suggests that customers on longer-term contracts are more likely to remain with the company.

![churn by contract](./churn%20by%20contract.png)

* **Customer churn by payment method**
  
The analysis revealed that customers who used electronic checks had the highest churn rate of 45.29%. Mailed checks recorded 19.11%, bank transfers 16.71%, while credit card payments had the lowest churn rate of 15.24%.
This suggests that customers using electronic checks were more likely to discontinue their subscriptions. The company should investigate possible payment-related challenges and improve the payment experience to encourage customer retention.

![churn by payment method](./churn%20by%20payment%20method.png)

* **Customer churn by internet service**
  
The analysis showed that customers using Fiber Optic internet service recorded the highest churn while Customers without internet service recorded the lowest churn.
This suggests that Fiber Optic customers were more likely to discontinue their subscriptions. The company should investigate possible service quality, pricing, or customer satisfaction issues affecting this group.

![churn by internet service](./churn%20by%20internet%20service.png)


* **Customer churn by senior citizen status**

The analysis revealed that senior citizens recorded a higher churn rate of 41.68%, compared to 23.61% among non-senior citizens.
This suggests that senior citizens were more likely to discontinue their subscriptions. The company could improve retention by providing better customer support and services that address the needs of this customer group.

![senior citizen churn rate](./senior%20citizen%20churn%20rate.png)

* **Average monthly charges of customers who churned and customers who stayed**

The analysis showed that customers who churned had an average monthly charge of ₦74.44, compared to ₦61.27 for customers who stayed.
This suggests that customers who left the company generally paid higher monthly charges than those who remained. The company should review its pricing structure and consider offering suitable plans to improve customer retention.

![Average monthly charges](./Average%20monthly%20charges.png)

**Key Findings and Insights**

The analysis revealed several factors associated with customer churn:

- Customers with short subscription periods recorded the highest churn rate.
- Monthly contract customers were more likely to leave than customers on longer-term contracts.
- Electronic check users recorded the highest churn rate among payment methods.
- Fiber Optic customers experienced higher churn than DSL customers.
- Senior citizens recorded a higher churn rate than non-senior citizens.
- Customers who churned had higher average monthly charges than those who stayed.
  
These findings suggest that contract type, tenure, payment method, internet service and monthly charges are important factors to consider when developing customer retention strategies.

**Recommendations**

- **Improve customer onboarding:** Provide additional support to new customers, especially during their first 12 months.
- **Encourage long-term contracts:** Offer attractive benefits to customers who choose annual or biannual subscriptions.
- **Review electronic check payments:** Investigate why electronic check users have a higher churn rate.
- **Improve Fiber Optic services:** Review service quality, pricing and customer satisfaction.
- **Support senior citizens:** Provide accessible customer service and suitable subscription options.
- **Review pricing:** Consider affordable plans and suitable offers for customers with higher monthly charges.

**Analytical dashboard**
  An analytical dashboard was created using Google Sheets to present the key findings from the customer churn analysis.

The dashboard provides a visual summary of the customer base through four key performance indicators (KPIs):

* Total Customers: 7,043
* Churned Customers: 1,869
* Churn Rate: 26.54%
* Customers Stayed: 5,174

It also includes visualizations showing customer churn by tenure, gender, contract type, payment method, internet service, and senior citizen status.

The dashboard makes it easier to understand customer behaviour, identify churn patterns and communicate important findings from the analysis.

![Telco Customer Dashboard](./Telco%20Customer%20Dashboard.png.png)

**Conclusion**

This project analysed customer churn in the telecommunications industry using MySQL for data cleaning and exploratory data analysis, and Google Sheets for data visualization and dashboard creation.

The analysis identified key factors associated with customer churn, including tenure, contract type, payment method, internet service, senior citizen status and monthly charges.

The findings revealed that although the majority of customers remained with the company, a significant proportion discontinued their subscriptions. The insights and recommendations from this project can help the company improve customer satisfaction, strengthen customer retention strategies and reduce customer churn.

This project provided practical experience in SQL, data cleaning, exploratory data analysis, data visualization and communicating business insights through a dashboard.
