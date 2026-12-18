SELECT
    customer_record_id,
    COUNT(DISTINCT customer_id) AS customer_count
FROM {{ ref('int_customers') }}
GROUP BY customer_record_id
HAVING COUNT(DISTINCT customer_id) > 1