USE upi_fraud_detection;

SELECT COUNT(*) AS total_rows
FROM transactions;

SELECT * FROM transactions LIMIT 10;

SELECT 
    is_fraud,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY is_fraud;

SELECT
    MIN(amount_inr) AS minimum_amount,
    MAX(amount_inr) AS maximum_amount,
    AVG(amount_inr) AS average_amount
FROM transactions;

SELECT
    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions;

SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr), 2) AS total_transaction_amount,
    ROUND(AVG(amount_inr), 2) AS average_transaction_amount,
    ROUND(SUM(CASE
        WHEN is_fraud = 1 THEN amount_inr
        ELSE 0
    END), 2) AS total_fraud_amount
FROM transactions;

SELECT
    is_fraud,
    COUNT(*) AS total_transactions,
    ROUND(AVG(amount_inr), 2) AS average_amount,
    ROUND(SUM(amount_inr), 2) AS total_amount,
    ROUND(MAX(amount_inr), 2) AS maximum_amount
FROM transactions
GROUP BY is_fraud;

SELECT
    merchant_category,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(SUM(amount_inr), 2) AS total_transaction_amount
FROM transactions
GROUP BY merchant_category
ORDER BY fraud_percentage DESC;

SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(
        AVG(amount_inr), 2
    ) AS average_transaction_amount
FROM transactions
GROUP BY transaction_type
ORDER BY fraud_percentage DESC;

SELECT
    upi_app,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(AVG(amount_inr), 2) AS average_amount
FROM transactions
GROUP BY upi_app
ORDER BY fraud_percentage DESC;

SELECT
    location,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(
        SUM(CASE
            WHEN is_fraud = 1 THEN amount_inr
            ELSE 0
        END), 2
    ) AS fraud_amount
FROM transactions
GROUP BY location
ORDER BY fraud_transactions DESC;

SELECT
    device_type,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(AVG(amount_inr), 2) AS average_amount
FROM transactions
GROUP BY device_type
ORDER BY fraud_percentage DESC;

SELECT
    upi_channel,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(AVG(amount_inr), 2) AS average_amount
FROM transactions
GROUP BY upi_channel
ORDER BY fraud_percentage DESC;

SELECT
    hour_of_day,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(AVG(amount_inr), 2) AS average_amount
FROM transactions
GROUP BY hour_of_day
ORDER BY hour_of_day;

SELECT
    day_of_week,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,

    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,

    ROUND(AVG(amount_inr), 2) AS average_amount

FROM transactions

GROUP BY day_of_week

ORDER BY
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;
    
    SELECT
    is_new_device,
    location_changed,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY is_new_device, location_changed
ORDER BY fraud_percentage DESC;

SELECT
    transaction_id,
    timestamp,
    sender_id,
    receiver_id,
    amount_inr,
    merchant_category,
    transaction_type,
    location,
    device_type,
    upi_app
FROM transactions
WHERE is_fraud = 1
ORDER BY amount_inr DESC
LIMIT 20;

SELECT
    sender_id,
    receiver_id,
    COUNT(*) AS transactions_to_receiver,
    MAX(txns_last_1h) AS max_txns_last_1h,
    MAX(same_receiver_txns_24h) AS max_same_receiver_txns,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(SUM(amount_inr), 2) AS total_amount
FROM transactions
GROUP BY sender_id, receiver_id
HAVING COUNT(*) >= 3
ORDER BY fraud_transactions DESC,
         transactions_to_receiver DESC
LIMIT 20;

SELECT
    sender_id,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,
    ROUND(
        SUM(CASE
            WHEN is_fraud = 1 THEN amount_inr
            ELSE 0
        END), 2
    ) AS total_fraud_amount
FROM transactions
GROUP BY sender_id
HAVING SUM(is_fraud) > 0
ORDER BY fraud_transactions DESC,
         total_fraud_amount DESC
LIMIT 10;

SELECT
    DATE_FORMAT(timestamp, '%Y-%m') AS month,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,

    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage,

    ROUND(
        SUM(CASE
            WHEN is_fraud = 1 THEN amount_inr
            ELSE 0
        END), 2
    ) AS fraud_amount,

    ROUND(AVG(amount_inr), 2) AS average_transaction_amount

FROM transactions
GROUP BY DATE_FORMAT(timestamp, '%Y-%m')
ORDER BY month;

USE upi_fraud_detection;

SELECT COUNT(*) AS total_records
FROM transactions;