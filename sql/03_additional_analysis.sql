-- CUSTOMER CHURN ANALYSIS
-- FILE 3: ADDITIONAL ANALYSIS
-- Purpose: Explore the relationship between contract type,
-- monthly charges and customer tenure to investigate
-- patterns associated with customer churn.

USE customer_churn_analysis;


-- SECTION 1: CONTRACT TYPE AND MONTHLY CHARGES

-- 1. Compare average monthly charges and churn rate across contract types
SELECT
    Contract,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM churn
GROUP BY Contract
ORDER BY churn_rate DESC;


-- SECTION 2: CONTRACT TYPE AND CUSTOMER TENURE

-- 2. Compare churn across contract types and tenure groups
SELECT
    Contract,
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN 'New'
        ELSE 'Existing'
    END AS customer_tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM churn
GROUP BY
    Contract,
    customer_tenure_group
ORDER BY
    Contract,
    customer_tenure_group;
