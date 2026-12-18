{{ config(severity='warn') }}

SELECT *
FROM {{ ref('stg_raw__products') }}
WHERE (product_weight_g IS NOT NULL AND product_weight_g <= 0)
   OR (product_length_cm IS NOT NULL AND product_length_cm <= 0)
   OR (product_height_cm IS NOT NULL AND product_height_cm <= 0)
   OR (product_width_cm IS NOT NULL AND product_width_cm <= 0)