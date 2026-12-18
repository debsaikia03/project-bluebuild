SELECT *
FROM {{ ref('stg_raw__products') }}
WHERE (product_name_length IS NOT NULL AND product_name_length < 0)
   OR (product_description_length IS NOT NULL AND product_description_length < 0)