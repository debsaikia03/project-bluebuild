SELECT *
FROM {{ ref('int_customers') }}
WHERE customer_state IS NULL
   OR NOT REGEXP_LIKE(customer_state, '^[A-Z]{2}$')