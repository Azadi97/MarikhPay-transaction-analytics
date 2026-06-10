{{ config(materialized='table') }}

SELECT
    operator,
    source,
    COUNT(*) AS total_txn,
    SUM(success_amount) AS total_revenue,
    COUNT(CASE WHEN success_amount != 0 THEN 1 END) / COUNT(*) AS success_rate,
    SUM(failed_amount) AS revenue_lost

FROM {{ ref('fact_transactions') }}