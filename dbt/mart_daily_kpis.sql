{{ config(materialized='table') }}

SELECT
    date_format(datetime, '%Y-%m-%d') AS date,
    source,
    COUNT(*) AS total_txn,
    COUNT(CASE WHEN success_amount != 0 THEN 1 END) AS successful_txn,
    COUNT(CASE WHEN success_amount = 0 THEN 1 END) AS failed_txn,
    SUM(success_amount) AS total_revenue,
    SUM(failed_amount) AS lost_revenue,
    COUNT(CASE WHEN success_amount != 0 THEN 1 END) / COUNT(*) AS success_rate
FROM {{ ref('fact_transactions') }}