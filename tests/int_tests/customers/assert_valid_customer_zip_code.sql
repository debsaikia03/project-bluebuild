SELECT *
FROM {{ ref('int_customers') }}
WHERE customer_zip_code_prefix IS NULL
   OR NOT REGEXP_LIKE(customer_zip_code_prefix, '^[0-9]{5}$')