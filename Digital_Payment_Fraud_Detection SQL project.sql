-- ======================================= 20 BUSSINESS QUESTION OF DIGITAL PAYMENT FRAUD DETECTION ===================================================

CREATE DATABASE Digital_Payment_Fraud_Detection;

USE Digital_Payment_Fraud_Detection;

SELECT * FROM digital_payment_fraud_detection;

-- 1) How many total transaction are in dataset?

SELECT 
    COUNT(*) as total_transaction
FROM
    Digital_Payment_Fraud_Detection;
    
-- ========================================================================================================================================================

-- 2) How many transaction are marked as fraud?

SELECT 
    COUNT(*) as total_transaction
FROM
    Digital_Payment_Fraud_Detection
WHERE
    fraud_label = 1;

-- ========================================================================================================================================================

-- 3) What's the average transaction amount for non-fraud transaction?

SELECT 
    ROUND(AVG(transaction_amount), 2) AS avg_transaction
FROM
    Digital_Payment_Fraud_Detection
WHERE
    fraud_label = 0;

-- ========================================================================================================================================================

-- 4) What is the total transaction amount for fraud transaction?

SELECT 
    ROUND(SUM(transaction_amount), 2) AS total_transaction
FROM
    Digital_Payment_Fraud_Detection
WHERE
    fraud_label = 1;

-- ========================================================================================================================================================

-- 5) Which payment mode has the highest number of transaction?

SELECT 
    payment_mode, COUNT(*) AS total_transaction
FROM
    Digital_Payment_Fraud_Detection
GROUP BY payment_mode
ORDER BY total_transaction DESC;


-- ========================================================================================================================================================

-- 6) What's the average IP risk score for fraud transaction , fraud lebel equals 1?

SELECT 
    ROUND(AVG(ip_risk_score), 3) AS avg_fraud_risk
FROM
    Digital_Payment_Fraud_Detection
WHERE
    fraud_label = 1;

-- ========================================================================================================================================================

-- 7) What's the average IP risk score for non-fraud transaction , fraud lebel equals 0?

SELECT 
    ROUND(AVG(ip_risk_score), 3) AS avg_non_fraud_risk
FROM
    Digital_Payment_Fraud_Detection
WHERE
    fraud_label = 0;

-- ========================================================================================================================================================

-- 8) Which transaction hour has the highest fraud rate?

SELECT 
    transaction_hour,
    COUNT(*) AS total_transaction,
    SUM(CASE
        WHEN fraud_label = 1 THEN 1
        ELSE 0
    END) AS fraud_transaction,
    ROUND(SUM(CASE
                WHEN fraud_label = 1 THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
            2) AS fraud_rate
FROM
    Digital_Payment_Fraud_Detection
GROUP BY transaction_hour
ORDER BY fraud_rate DESC;

-- ========================================================================================================================================================

-- 9)  Which device location has the highest number of fraudulent transaction?

SELECT 
    device_location, COUNT(*) AS high_fraud_transaction
FROM
    digital_payment_fraud_detection
WHERE
    fraud_label = 1
GROUP BY device_location
ORDER BY high_fraud_transaction DESC
LIMIT 1;

-- ========================================================================================================================================================

-- 10) Find the total number of fraudulent transaction for each payment method and arrange the result from highest to lowest?

SELECT payment_mode, COUNT(*) AS fraud_transaction 
FROM digital_payment_fraud_detection
WHERE fraud_label = 1
GROUP BY payment_mode 
ORDER BY fraud_transaction DESC;

-- ========================================================================================================================================================

-- 11) Find the percentage of fraudulent transaction out of total transaction for each payment mode?

SELECT payment_mode,
ROUND(SUM(CASE WHEN fraud_label = 1 THEN 1 ELSE 0 END) *100 /COUNT(*),2) AS fraud_percentage
FROM digital_payment_fraud_detection
GROUP BY payment_mode
ORDER BY fraud_percentage DESC;

-- ========================================================================================================================================================

-- 12) Find the average transaction amount between fraud and non-fraud transaction?

SELECT fraud_label, ROUND(AVG(transaction_amount),2) AS avg_transaction_amount
FROM digital_payment_fraud_detection 
GROUP BY fraud_label;

-- ========================================================================================================================================================

-- 13) Find the top 5 customer who have made the highest number of fraudulent transaction?

SELECT user_id, count(*) AS total_fraud
FROM digital_payment_fraud_detection
WHERE fraud_label = 1
GROUP BY user_id
ORDER BY total_fraud DESC
LIMIT 5;

-- ========================================================================================================================================================

-- 14) Find the total fraudulent transaction amount for each device location and arrange the locations from highest to lowest?

SELECT device_location, ROUND(SUM(transaction_amount),2) AS total_fraud_amount
FROM digital_payment_fraud_detection
WHERE fraud_label = 1
GROUP BY device_location 
ORDER BY total_fraud_amount DESC;


-- ========================================================================================================================================================

-- 15) Find customers whose number of fraudulent transaction is greater than the average number of 
--     fraudulent transaction per customer?

SELECT 
    user_id, COUNT(*) AS fraud_count
FROM
    digital_payment_fraud_detection
WHERE
    fraud_label = 1
GROUP BY user_id
HAVING COUNT(*) > (SELECT 
        AVG(customer_fraud_count)
    FROM
        (SELECT 
            user_id, COUNT(*) AS customer_fraud_count
        FROM
            digital_payment_fraud_detection
        WHERE
            fraud_label = 1
        GROUP BY user_id) AS fraud_summary)
ORDER BY fraud_count DESC;

-- ========================================================================================================================================================

-- 16) Which are the top 3 customers who have the highest total fraudulent transaction?

WITH customer_fraud AS
			(SELECT user_id, SUM(transaction_amount) AS total_fraud_amount
			       FROM digital_payment_fraud_detection
				   WHERE fraud_label = 1
				   GROUP BY user_id
),
ranked_customers AS 
				(SELECT user_id, total_fraud_amount, 
			     DENSE_RANK() OVER (ORDER BY total_fraud_amount DESC) AS customer_rank 
                 FROM customer_fraud)
                 
SELECT user_id, total_fraud_amount, customer_rank
FROM ranked_customers WHERE customer_rank <=3
ORDER BY customer_rank;

-- ========================================================================================================================================================

-- 17) Rank all device locations based on their total fraudulent transaction amount from highest to lowest?

SELECT device_location , 
					ROUND(SUM(transaction_amount),2) AS total_fraud_amount, 
                    RANK() OVER (ORDER BY sum(transaction_amount) DESC) AS rnk 
										FROM digital_payment_fraud_detection 
										WHERE fraud_label = 1 
										GROUP BY device_location;
                

-- ========================================================================================================================================================

-- 18) Identify payment mode whose fraud rate is higher than the overall fraud rate of all transaction?

SELECT 
    payment_mode,
    COUNT(*) AS total_transaction,
    SUM(fraud_label = 1) AS fraud_count,
    ROUND(SUM(fraud_label = 1) * 100 / COUNT(*), 2) AS fraud_rate
FROM
    digital_payment_fraud_detection
GROUP BY payment_mode
HAVING fraud_rate > (SELECT 
        SUM(fraud_label = 1) * 100 / COUNT(*)
    FROM
        digital_payment_fraud_detection)
ORDER BY fraud_rate DESC;

-- ========================================================================================================================================================

-- 19) What percentage of the total fraudulent transaction amount comes from each payment mode? 

WITH payment_fraud AS (
    SELECT
        payment_mode,
        SUM(CASE
            WHEN fraud_label = 1 THEN transaction_amount
            ELSE 0
        END) AS fraud_amount
    FROM Digital_Payment_Fraud_Detection
    GROUP BY payment_mode
)
SELECT
    payment_mode,
    ROUND(fraud_amount, 2) AS fraud_amount,
    ROUND(
        fraud_amount * 100.0 /
        SUM(fraud_amount) OVER (), 2
    ) AS fraud_amount_percentage
FROM payment_fraud
ORDER BY fraud_amount_percentage DESC;
                        
-- ========================================================================================================================================================

-- 20) Which payment mode has the highest average IP risk score for fraudulent transactions?

SELECT
    payment_mode,
    COUNT(*) AS fraud_transactions,
    ROUND(AVG(ip_risk_score), 2) AS avg_ip_risk_score
FROM Digital_Payment_Fraud_Detection
WHERE fraud_label = 1
GROUP BY payment_mode
ORDER BY avg_ip_risk_score DESC;


