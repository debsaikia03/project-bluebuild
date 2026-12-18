SELECT *
FROM {{ ref('stg_raw__sellers') }}
WHERE seller_state IS NOT NULL
  AND NOT REGEXP_LIKE(seller_state, '^[A-Za-z]{2}$')