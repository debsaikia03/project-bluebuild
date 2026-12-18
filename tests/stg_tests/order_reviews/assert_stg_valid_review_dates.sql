SELECT *
FROM {{ ref('stg_raw__order_reviews') }}
WHERE review_creation_date IS NULL
   OR review_creation_date > CURRENT_TIMESTAMP()