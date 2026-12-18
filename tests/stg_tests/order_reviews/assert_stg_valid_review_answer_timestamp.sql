SELECT *
FROM {{ ref('stg_raw__order_reviews') }}
WHERE review_answer_timestamp IS NOT NULL
  AND review_answer_timestamp < review_creation_date