SELECT *
FROM {{ ref('stg_raw__order_payments') }}
WHERE payment_value IS NOT NULL
  AND payment_value < 0