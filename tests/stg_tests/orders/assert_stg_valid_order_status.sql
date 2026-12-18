SELECT *
FROM {{ ref('stg_raw__orders') }}
WHERE order_status IS NOT NULL
  AND LOWER(TRIM(order_status)) NOT IN (
      'created',
      'approved',
      'invoiced',
      'processing',
      'shipped',
      'delivered',
      'unavailable',
      'canceled'
  )