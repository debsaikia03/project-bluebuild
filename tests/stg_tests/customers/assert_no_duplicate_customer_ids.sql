SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM {{ ref('stg_raw__customers') }}
GROUP BY customer_id
HAVING COUNT(*) > 1