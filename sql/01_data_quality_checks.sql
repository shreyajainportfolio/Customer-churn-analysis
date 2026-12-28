-- CUSTOMER CHURN ANALYSIS
-- FILE 1: DATA QUALITY CHECKS
-- Purpose: Inspect, validate and investigate data quality
-- before conducting exploratory analysis.

USE customer_churn_analysis;


-- SECTION 1: INITIAL DATASET INSPECTION

-- 1. Preview the dataset
SELECT *
FROM churn;

-- 2. Check total number of records
SELECT COUNT(*) AS total_records
FROM churn;

-- 3. Inspect table structure
DESCRIBE churn;

-- 4. Inspect column definitions
SHOW COLUMNS FROM churn;

-- 5. Count total number of columns
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'customer_churn_analysis'
AND TABLE_NAME = 'churn';


-- SECTION 2: INVESTIGATING TOTALCHARGES

-- 6. Check for NULL values
SELECT *
FROM churn
WHERE TotalCharges IS NULL;

-- 7. Check for empty strings
SELECT *
FROM churn
WHERE TotalCharges = '';

-- 8. Inspect customers with zero tenure
SELECT customerID, tenure, TotalCharges
FROM churn
WHERE tenure = 0;

-- 9. Check for whitespace-only values
SELECT customerID, tenure, TotalCharges
FROM churn
WHERE TRIM(TotalCharges) = '';

-- 10. Examine the length of TotalCharges values
SELECT customerID, tenure, TotalCharges,
       LENGTH(TotalCharges) AS value_length
FROM churn
WHERE tenure = 0;

-- 11. Count whitespace-only values among zero-tenure customers
SELECT COUNT(*) AS whitespace_only_values
FROM churn
WHERE tenure = 0
AND TRIM(TotalCharges) = '';


-- SECTION 3: DUPLICATE AND MISSING VALUE CHECKS

-- 12. Check for duplicate customer IDs
SELECT
    customerID,
    COUNT(*) AS record_count
FROM churn
GROUP BY customerID
HAVING COUNT(*) > 1;

-- 13. Check NULL values across all columns
SELECT
    SUM(customerID IS NULL) AS customerID_nulls,
    SUM(gender IS NULL) AS gender_nulls,
    SUM(SeniorCitizen IS NULL) AS SeniorCitizen_nulls,
    SUM(Partner IS NULL) AS Partner_nulls,
    SUM(Dependents IS NULL) AS Dependents_nulls,
    SUM(tenure IS NULL) AS tenure_nulls,
    SUM(PhoneService IS NULL) AS PhoneService_nulls,
    SUM(MultipleLines IS NULL) AS MultipleLines_nulls,
    SUM(InternetService IS NULL) AS InternetService_nulls,
    SUM(OnlineSecurity IS NULL) AS OnlineSecurity_nulls,
    SUM(OnlineBackup IS NULL) AS OnlineBackup_nulls,
    SUM(DeviceProtection IS NULL) AS DeviceProtection_nulls,
    SUM(TechSupport IS NULL) AS TechSupport_nulls,
    SUM(StreamingTV IS NULL) AS StreamingTV_nulls,
    SUM(StreamingMovies IS NULL) AS StreamingMovies_nulls,
    SUM(Contract IS NULL) AS Contract_nulls,
    SUM(PaperlessBilling IS NULL) AS PaperlessBilling_nulls,
    SUM(PaymentMethod IS NULL) AS PaymentMethod_nulls,
    SUM(MonthlyCharges IS NULL) AS MonthlyCharges_nulls,
    SUM(TotalCharges IS NULL) AS TotalCharges_nulls,
    SUM(Churn IS NULL) AS Churn_nulls
FROM churn;


-- SECTION 4: CATEGORICAL VALUE VALIDATION

-- 14. Inspect distinct values in important columns
SELECT DISTINCT Churn FROM churn;
SELECT DISTINCT Contract FROM churn;
SELECT DISTINCT PaymentMethod FROM churn;
SELECT DISTINCT InternetService FROM churn;

-- 15. Inspect distinct values across multiple categorical columns
SELECT 'gender' AS column_name, gender AS category FROM churn
UNION
SELECT 'Partner', Partner FROM churn
UNION
SELECT 'Dependents', Dependents FROM churn
UNION
SELECT 'PhoneService', PhoneService FROM churn
UNION
SELECT 'MultipleLines', MultipleLines FROM churn
UNION
SELECT 'OnlineSecurity', OnlineSecurity FROM churn
UNION
SELECT 'OnlineBackup', OnlineBackup FROM churn
UNION
SELECT 'DeviceProtection', DeviceProtection FROM churn
UNION
SELECT 'TechSupport', TechSupport FROM churn
UNION
SELECT 'StreamingTV', StreamingTV FROM churn
UNION
SELECT 'StreamingMovies', StreamingMovies FROM churn
UNION
SELECT 'PaperlessBilling', PaperlessBilling FROM churn;


-- SECTION 5: NUMERIC VALIDATION

-- 16. Check numeric ranges and averages
SELECT
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure,
    AVG(tenure) AS avg_tenure,
    MIN(MonthlyCharges) AS min_monthly_charges,
    MAX(MonthlyCharges) AS max_monthly_charges,
    AVG(MonthlyCharges) AS avg_monthly_charges
FROM churn;

-- 17. Preview TotalCharges values
SELECT TotalCharges
FROM churn
LIMIT 10;


-- SECTION 6: TOTALCHARGES NUMERIC CONVERSION

-- 18. Convert TotalCharges into a numeric value for analysis.
-- TRIM removes surrounding whitespace.
-- NULLIF converts empty strings into NULL.
-- CAST converts valid values into DECIMAL.
-- The original table is not modified.

SELECT
    customerID,
    tenure,
    TotalCharges,
    CAST(
        NULLIF(TRIM(TotalCharges), '') AS DECIMAL(10,2)
    ) AS totalcharges_numeric
FROM churn;

-- 19. Inspect rows where conversion produces NULL
SELECT
    customerID,
    tenure,
    TotalCharges,
    CAST(
        NULLIF(TRIM(TotalCharges), '') AS DECIMAL(10,2)
    ) AS totalcharges_numeric
FROM churn
WHERE TRIM(TotalCharges) = '';
