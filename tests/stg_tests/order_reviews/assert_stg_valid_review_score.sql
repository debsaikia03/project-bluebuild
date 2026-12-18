SELECT *
FROM {{ ref('stg_raw__order_reviews') }}
WHERE review_score IS NOT NULL
  AND review_score NOT BETWEEN 1 AND 5