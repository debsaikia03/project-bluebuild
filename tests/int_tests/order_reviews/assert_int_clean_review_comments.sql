SELECT *
FROM {{ ref('int_order_reviews') }}
WHERE review_comment_title = ''
   OR review_comment_message = ''
   OR TRIM(review_comment_title) = ''
   OR TRIM(review_comment_message) = ''