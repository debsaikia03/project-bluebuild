SELECT *
FROM {{ ref('stg_raw__customers') }}
WHERE customer_state IS NOT NULL
  AND NOT REGEXP_LIKE(customer_state, '^[A-Za-z]{2}$')