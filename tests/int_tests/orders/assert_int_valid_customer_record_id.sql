SELECT *
FROM {{ ref('int_orders') }}
WHERE customer_record_id IS NULL
   OR TRIM(customer_record_id) = ''