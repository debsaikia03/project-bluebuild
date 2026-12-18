SELECT
    customer_record_id,
    COUNT(*) AS duplicate_count
FROM {{ ref('int_customers') }}
GROUP BY customer_record_id
HAVING COUNT(*) > 1