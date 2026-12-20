
{{
    config(
        materialized='table'
    )
}}

SELECT
    {{ dbt_utils.generate_surrogate_key(['p.product_id']) }}
        AS product_key,

    p.product_id,

    COALESCE(
        t.product_category_name_english,
        p.product_category_name,
        'unknown'
    ) AS product_category_name,

    p.product_name_length,
    p.product_description_length,
    p.product_photos_qty,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm

FROM {{ ref('int_products') }} p

LEFT JOIN {{ ref('product_category_name_translation') }} t
    ON p.product_category_name = t.product_category_name
