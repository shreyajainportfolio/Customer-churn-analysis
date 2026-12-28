# Customer Churn Analysis: Identifying Patterns and Recommending Retention Strategies

## 1. Project Overview

Customer churn is an important business challenge for subscription-based companies. Understanding which customers are more likely to leave can help businesses develop effective customer retention strategies.

This project uses SQL to analyse customer churn patterns in a telecommunications dataset, identify customer segments associated with higher churn, and develop data-driven recommendations to support customer retention.

## 2. Business Objective

The primary objectives of this analysis are to:

- Understand the overall customer churn rate.
- Identify customer segments with higher churn rates.
- Examine the relationship between churn, contract type, tenure, internet service, payment methods and customer charges.
- Develop actionable recommendations to improve customer retention.

## 3. Dataset

The analysis uses the IBM Telco Customer Churn dataset.

- **Total records:** 7,043 customers
- **Total columns:** 21
- **Data type:** Customer demographic, account, service and billing information.
- **Target variable:** Churn

The dataset contains information about customer tenure, contract type, internet services, payment methods, monthly charges, total charges and churn status.

**Dataset source:** [IBM Telco Customer Churn Dataset](https://github.com/IBM/telco-customer-churn-on-icp4d)

## 4. Tools and Technologies

- **MySQL:** Data exploration, data quality checks and analysis.
- **MySQL Workbench:** SQL query development and execution.
- **GitHub:** Project documentation and version control.

## 5. Analysis Workflow

The project was completed through the following stages:

1. **Data Quality Checks:** Inspected the dataset structure, record count, column information, duplicate customer IDs, missing values and categorical values. Investigated whitespace-only entries in the TotalCharges column and handled them during numeric conversion in queries.

2. **Exploratory Data Analysis:** Analysed overall churn and examined churn patterns across contract types, internet services, payment methods, customer tenure groups and monthly charge groups.

3. **Additional Analysis:** Investigated the relationship between contract type and average monthly charges, and compared churn patterns across contract types and customer tenure groups.

4. **Business Interpretation:** Interpreted the findings and developed customer retention recommendations while considering the limitations of the available data.

## 6. Key Findings

### Overall Churn

- Overall customer churn rate was **26.54%**, representing 1,869 out of 7,043 customers.

### Contract Type

- Month-to-month contracts had the highest churn rate at **42.71%**.
- One-year contracts had a churn rate of **11.27%**.
- Two-year contracts had the lowest churn rate at **2.83%**.

### Customer Tenure

- Customers with tenure of 0–12 months had a churn rate of **47.44%**.
- Customers with tenure of 13–48 months had a churn rate of **23.64%**.
- Customers with tenure of 49–72 months had a churn rate of **9.51%**.

### Internet Service

- Fiber optic customers had a churn rate of **41.89%**, compared with 18.96% for DSL customers and 7.40% for customers without internet service.

### Payment Method

- Customers using electronic checks had the highest churn rate at **45.29%**.
- Automatic bank transfer and credit card payments had lower churn rates.

### Monthly Charges

- Customers in the high monthly-charge group had a churn rate of **35.36%**, compared with 10.89% in the low-charge group.
- The charge groups were defined for exploratory analysis using analyst-selected thresholds.

### Additional Analysis

- Average monthly charges were relatively close across contract types, while their churn rates differed considerably.
- New customers on month-to-month contracts had a churn rate of **51.35%**.
- This highlights the importance of examining customer tenure alongside contract type rather than considering these factors independently.

## 7. Business Recommendations

Based on the analysis, the following actions could be explored:

1. **Strengthen Customer Onboarding:** Introduce early engagement initiatives and proactive support for new customers, particularly during their first year.

2. **Encourage Longer-Term Contracts:** Explore loyalty benefits, incentives and suitable contract options to encourage customers to move beyond month-to-month plans.

3. **Investigate Fiber Optic Churn:** Examine service reliability, pricing, customer support and satisfaction among fiber optic customers.

4. **Review Payment Experience:** Investigate the electronic check payment experience and explore whether simpler automatic payment options could improve retention.

5. **Review Pricing and Value:** Assess whether high-charge customer segments perceive sufficient value in their plans and consider targeted retention offers.

These recommendations are potential areas for further investigation and testing, rather than established causes of churn.

## 8. Limitations

- The dataset does not include direct customer feedback or confirmed reasons for leaving.
- Customer satisfaction, service outage and complaint history are not available.
- The analysis identifies associations and patterns, not causal relationships.
- Retention recommendations would require further testing and evaluation using additional business data.

## 9. Repository Structure

```text
customer-churn-analysis/
│
├── data/
│   └── Telco_Customer_Churn.csv
│
├── sql/
│   ├── 01_data_quality_checks.sql
│   ├── 02_exploratory_data_analysis.sql
│   └── 03_additional_analysis.sql
│
└── README.md
```

## 10. How to Run the Project

1. Download or clone this repository.
2. Import the CSV dataset into MySQL Workbench.
3. Create the `customer_churn_analysis` database and import the data into a table named `churn`.
4. Run the SQL scripts in the `sql` folder in numerical order.
