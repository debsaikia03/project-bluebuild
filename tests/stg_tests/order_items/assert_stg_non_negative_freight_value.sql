SELECT *
FROM {{ ref('stg_raw__order_items') }}
WHERE freight_value IS NOT NULL
  AND freight_value < 0