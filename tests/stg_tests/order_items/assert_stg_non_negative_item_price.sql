SELECT *
FROM {{ ref('stg_raw__order_items') }}
WHERE price IS NOT NULL
  AND price < 0