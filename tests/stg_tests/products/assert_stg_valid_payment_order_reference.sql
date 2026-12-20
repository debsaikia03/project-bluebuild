SELECT
    p.*
FROM {{ ref('stg_raw__order_payments') }} p
LEFT JOIN {{ ref('stg_raw__orders') }} o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL