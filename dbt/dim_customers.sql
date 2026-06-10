{{ config(materialized='table') }}

SELECT 
    customer_id,
    source,
    count(*) AS total_txn,
    COUNT(CASE WHEN success_amount != 0 THEN 1 END) / COUNT(*) AS success_rate,
    SUM(success_amount) AS total_revenue,
    AVG(success_amount) AS avg_txn_amount,
    MIN(datetime) AS first_transaction_date,
    MAX(datetime) AS last_transaction_date
FROM {{ ref('fact_transactions') }}
GROUP BY customer_id