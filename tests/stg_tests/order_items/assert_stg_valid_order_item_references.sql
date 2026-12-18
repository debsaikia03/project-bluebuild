SELECT
    oi.*
FROM {{ ref('stg_raw__order_items') }} oi
LEFT JOIN {{ ref('stg_raw__orders') }} o
    ON oi.order_id = o.order_id
LEFT JOIN {{ ref('stg_raw__products') }} p
    ON oi.product_id = p.product_id
LEFT JOIN {{ ref('stg_raw__sellers') }} s
    ON oi.seller_id = s.seller_id
WHERE o.order_id IS NULL
   OR p.product_id IS NULL
   OR s.seller_id IS NULL