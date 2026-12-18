SELECT *
FROM {{ ref('stg_raw__customers') }}
WHERE customer_id IS NULL