SELECT *
FROM {{ ref('int_customers') }}
WHERE customer_record_id IS NULL
   OR customer_id IS NULL
   OR customer_zip_code_prefix IS NULL
   OR customer_city IS NULL
   OR customer_state IS NULL