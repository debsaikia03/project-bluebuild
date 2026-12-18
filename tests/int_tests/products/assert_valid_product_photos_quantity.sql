SELECT *
FROM {{ ref('int_products') }}
WHERE product_photos_qty IS NOT NULL
  AND product_photos_qty < 0