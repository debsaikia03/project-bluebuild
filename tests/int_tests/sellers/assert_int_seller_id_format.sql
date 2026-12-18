SELECT *
FROM {{ ref('int_sellers') }}
WHERE seller_id IS NULL
   OR seller_id != TRIM(seller_id)