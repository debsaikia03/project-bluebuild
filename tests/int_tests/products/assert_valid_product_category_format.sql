SELECT *
FROM {{ ref('int_products') }}
WHERE product_category_name IS NOT NULL
  AND product_category_name != LOWER(TRIM(product_category_name))