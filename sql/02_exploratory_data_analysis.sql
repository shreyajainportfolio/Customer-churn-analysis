-- CUSTOMER CHURN ANALYSIS
-- FILE 2: EXPLORATORY DATA ANALYSIS
-- Purpose: Analyse customer churn patterns across key customer
-- segments and identify areas that may require retention attention.

USE customer_churn_analysis;


-- SECTION 1: OVERALL CUSTOMER CHURN

-- 1. Customer count and churn distribution
SELECT
    Churn,
    COUNT(*) AS customer_count
FROM churn
GROUP BY Churn;


-- SECTION 2: CHURN BY CONTRACT TYPE

-- 2. Customer distribution by contract and churn status
SELECT
    Contract,
    Churn,
    COUNT(*) AS customer_count
FROM churn
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

-- 3. Total customers, churned customers and churn rate by contract
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM churn
GROUP BY Contract
ORDER BY churn_rate DESC;


-- SECTION 3: CHURN BY INTERNET SERVICE

-- 4. Churn rate by internet service type
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM churn
GROUP BY InternetService
ORDER BY churn_rate DESC;


-- SECTION 4: CHURN BY PAYMENT METHOD

-- 5. Churn rate by payment method
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM churn
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;


-- SECTION 5: CHURN BY CUSTOMER TENURE

-- 6. Group customers by tenure and calculate churn rate
SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN 'New'
        WHEN tenure BETWEEN 13 AND 48 THEN 'Medium'
        ELSE 'Long-term'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM churn
GROUP BY tenure_group
ORDER BY churn_rate DESC;


-- SECTION 6: CHURN BY MONTHLY CHARGES

-- 7. Group customers by monthly charges and calculate churn rate
-- Charge bands are exploratory analyst-defined categories.
SELECT
    CASE
        WHEN MonthlyCharges <= 35 THEN 'Low'
        WHEN MonthlyCharges <= 70 THEN 'Medium'
        ELSE 'High'
    END AS monthly_charge_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM churn
GROUP BY monthly_charge_group
ORDER BY churn_rate DESC;


-- SECTION 7: CHARGES AND CHURN

-- 8. Average total charges by churn status
SELECT
    Churn,
    ROUND(AVG(
        CAST(NULLIF(TRIM(TotalCharges), '') AS DECIMAL(10,2))
    ), 2) AS average_total_charges
FROM churn
GROUP BY Churn;

-- 9. Average monthly charges by churn status
SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM churn
GROUP BY Churn;
