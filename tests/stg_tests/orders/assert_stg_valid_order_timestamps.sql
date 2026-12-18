SELECT *
FROM {{ ref('stg_raw__orders') }}
WHERE order_purchase_timestamp IS NULL
   OR order_purchase_timestamp < '2016-01-01'
   OR order_purchase_timestamp > CURRENT_TIMESTAMP()