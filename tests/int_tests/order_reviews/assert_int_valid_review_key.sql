SELECT
    review_id,
    order_id,
    COUNT(*) AS duplicate_count
FROM {{ ref('int_order_reviews') }}
GROUP BY
    review_id,
    order_id
HAVING COUNT(*) > 1