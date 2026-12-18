SELECT
    r.*
FROM {{ ref('stg_raw__order_reviews') }} r
LEFT JOIN {{ ref('stg_raw__orders') }} o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL