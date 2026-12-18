SELECT *
FROM {{ ref('stg_raw__customers') }}
WHERE customer_zip_code_prefix IS NOT NULL
  AND NOT REGEXP_LIKE(
      TO_VARCHAR(customer_zip_code_prefix),
      '^[0-9]{1,5}$'
  )