-- ====================================================================
-- E-COMMERCE CUSTOMER CHURN ANALYSIS SCRIPT
-- Objective: Identify risk factors causing customers to stop buying.
-- ====================================================================

-- 1. DATA CLEANING: Handling missing values in customer profiles
-- Replacing blank tenure records with the average tenure to avoid skewed metrics.
SELECT 
    customer_id,
    customer_name,
    COALESCE(tenure_months, (SELECT AVG(tenure_months) FROM customers)) AS cleaned_tenure,
    complaint_logged,
    churned
FROM customers;


-- 2. INVESTIGATION 1: Does customer support complaints directly correlate with churn?
-- Metric: Churn Rate by Complaint Status
SELECT 
    complaint_logged,
    COUNT(customer_id) AS total_customers,
    SUM(churned) AS total_churned,
    ROUND((SUM(churned) * 100.0 / COUNT(customer_id)), 2) AS churn_rate_percentage
FROM customers
GROUP BY complaint_logged;


-- 3. INVESTIGATION 2: The Impact of Cashback Incentives & Discounts
-- Checking if customers who receive less cashback are more likely to leave.
SELECT 
    churned,
    ROUND(AVG(cashback_amount), 2) AS avg_cashback_received,
    ROUND(AVG(warehouse_to_home_distance), 1) AS avg_delivery_distance_miles
FROM customers
GROUP BY churned;


-- 4. INVESTIGATION 3: High-Risk Segment Identification
-- Pulling a list of active users who fit high-risk profiles for targeted marketing.
SELECT 
    customer_id, 
    customer_name, 
    tenure_months, 
    preferred_login_device
FROM customers
WHERE churned = 0 
  AND complaint_logged = 1 
  AND tenure_months < 6
ORDER BY tenure_months ASC;