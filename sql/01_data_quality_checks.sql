-- CUSTOMER CHURN ANALYSIS
-- FILE 1: DATA QUALITY CHECKS
-- Purpose: Inspect the dataset before beginning analysis.

-- 1. Check the total number of records
SELECT COUNT(*) AS total_records
FROM churn;


-- 2. Inspect the table structure
DESCRIBE churn;


-- 3. Check the total number of columns
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME = 'churn';


-- 4. Check for NULL values across all columns
SELECT
    SUM(customerID IS NULL) AS null_customerID,
    SUM(gender IS NULL) AS null_gender,
    SUM(SeniorCitizen IS NULL) AS null_SeniorCitizen,
    SUM(Partner IS NULL) AS null_Partner,
    SUM(Dependents IS NULL) AS null_Dependents,
    SUM(tenure IS NULL) AS null_tenure,
    SUM(PhoneService IS NULL) AS null_PhoneService,
    SUM(MultipleLines IS NULL) AS null_MultipleLines,
    SUM(InternetService IS NULL) AS null_InternetService,
    SUM(OnlineSecurity IS NULL) AS null_OnlineSecurity,
    SUM(OnlineBackup IS NULL) AS null_OnlineBackup,
    SUM(DeviceProtection IS NULL) AS null_DeviceProtection,
    SUM(TechSupport IS NULL) AS null_TechSupport,
    SUM(StreamingTV IS NULL) AS null_StreamingTV,
    SUM(StreamingMovies IS NULL) AS null_StreamingMovies,
    SUM(Contract IS NULL) AS null_Contract,
    SUM(PaperlessBilling IS NULL) AS null_PaperlessBilling,
    SUM(PaymentMethod IS NULL) AS null_PaymentMethod,
    SUM(MonthlyCharges IS NULL) AS null_MonthlyCharges,
    SUM(TotalCharges IS NULL) AS null_TotalCharges,
    SUM(Churn IS NULL) AS null_Churn
FROM churn;


-- 5. Check for duplicate customer IDs
SELECT
    customerID,
    COUNT(*) AS duplicate_count
FROM churn
GROUP BY customerID
HAVING COUNT(*) > 1;


-- 6. Check whitespace-only values in TotalCharges
SELECT
    COUNT(*) AS whitespace_only_values
FROM churn
WHERE TRIM(TotalCharges) = '';


-- 7. Inspect distinct categorical values
SELECT DISTINCT Contract FROM churn;
SELECT DISTINCT InternetService FROM churn;
SELECT DISTINCT PaymentMethod FROM churn;
SELECT DISTINCT Churn FROM churn;


-- 8. Check numeric ranges
SELECT
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure,
    AVG(tenure) AS avg_tenure,
    MIN(MonthlyCharges) AS min_monthly_charges,
    MAX(MonthlyCharges) AS max_monthly_charges,
    AVG(MonthlyCharges) AS avg_monthly_charges
FROM churn;


-- 9. Validate TotalCharges conversion
-- TRIM removes surrounding whitespace.
-- NULLIF converts empty strings into NULL.
-- CAST converts valid values into a numeric format.
-- This query does not modify the original table.

SELECT
    customerID,
    tenure,
    TotalCharges,
    CAST(
        NULLIF(TRIM(TotalCharges), '') AS DECIMAL(10,2)
    ) AS total_charges_numeric
FROM churn;
