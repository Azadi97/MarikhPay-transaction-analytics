{{ config(materialized='table') }}

SELECT customer_id,
    source,
    operator,
    amount,
    CASE WHEN final_status = 'fail' THEN amount ELSE 0 END AS failed_amount,
    CASE WHEN final_status = 'success' THEN amount ELSE 0 END AS success_amount,
    final_status,
    txn_status,
    datetime
    FROM {{ ref('int_transactions_union') }}
