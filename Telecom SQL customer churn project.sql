create database customer_churn;
use customer_churn;

-- KPI 1: Total Customers vs Churned vs Active
SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Churn = 'No'  THEN 1 ELSE 0 END) AS active_customers
FROM `telco-customer-churn`;

-- KPI 2: Overall Churn Rate (%)
SELECT 
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`;

-- KPI 3: Churn Rate by Contract Type
SELECT 
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- KPI 4: Churn Rate by Internet Service Type
SELECT 
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- KPI 5: Average Monthly & Total Charges - Churned vs Active
SELECT 
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges), 2)   AS avg_total_charges
FROM `telco-customer-churn`
GROUP BY Churn;

-- KPI 6: Churn Rate by Payment Method
SELECT 
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- KPI 7: Churn Rate by Gender
SELECT 
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY gender;

-- KPI 8: Senior Citizen vs Non-Senior Churn Rate
SELECT 
    CASE WHEN SeniorCitizen = 1 THEN 'Senior' ELSE 'Non-Senior' END 
    AS citizen_type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY citizen_type;

-- KPI 9: Churn Rate by Tenure Bucket
SELECT 
    CASE 
        WHEN tenure <= 12 THEN 'New (0-12 months)'
        WHEN tenure BETWEEN 13 AND 36 THEN 'Mid (13-36 months)'
        ELSE 'Long-term (> 36 months)'
    END AS tenure_bucket,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY tenure_bucket
ORDER BY churn_rate_pct DESC;

-- KPI 10: Impact of Tech Support on Churn
SELECT 
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY TechSupport
ORDER BY churn_rate_pct DESC;

-- KPI 11: Impact of Online Security on Churn
SELECT 
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
    AS churn_rate_pct
FROM `telco-customer-churn`
GROUP BY OnlineSecurity
ORDER BY churn_rate_pct DESC;

-- KPI 12: Total Revenue Lost Due to Churn
SELECT 
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) 
    AS monthly_revenue_lost,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN TotalCharges ELSE 0 END), 2) 
    AS total_revenue_lost
FROM `telco-customer-churn`;

-- KPI 13: Running Total of Revenue Lost (Window Function + CTE)
WITH churned AS (
    SELECT 
        customerID, tenure,
        MonthlyCharges, TotalCharges
    FROM `telco-customer-churn`
    WHERE Churn = 'Yes'
)
SELECT 
    customerID, tenure,
    MonthlyCharges,
    SUM(MonthlyCharges) OVER(ORDER BY tenure) AS running_revenue_lost
FROM churned
ORDER BY tenure;

-- KPI 14: Top 10 High Value Churned Customers
SELECT 
    customerID, gender, Contract,
    PaymentMethod, tenure,
    MonthlyCharges, TotalCharges
FROM `telco-customer-churn`
WHERE Churn = 'Yes'
ORDER BY TotalCharges DESC
LIMIT 10;

-- KPI 15: At-Risk Customers (Active + Month-to-Month + High Charges)
SELECT 
    customerID, gender, tenure,
    Contract, MonthlyCharges, PaymentMethod
FROM `telco-customer-churn`
WHERE Churn = 'No'
AND Contract = 'Month-to-month'
AND MonthlyCharges > (SELECT AVG(MonthlyCharges) FROM `telco-customer-churn`)
ORDER BY MonthlyCharges DESC;

