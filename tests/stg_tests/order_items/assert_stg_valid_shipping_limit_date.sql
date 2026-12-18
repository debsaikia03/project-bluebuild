SELECT *
FROM {{ ref('stg_raw__order_items') }}
WHERE shipping_limit_date IS NULL