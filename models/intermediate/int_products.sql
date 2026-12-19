{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='product_id'
    )
}}

SELECT
    TRIM(product_id) AS product_id,

    LOWER(TRIM(product_category_name)) AS product_category_name,

    product_name_length,
    product_description_length,
    product_photos_qty,

    NULLIF(
        CASE
            WHEN product_weight_g < 0 THEN 0
            ELSE product_weight_g
        END, 0
    ) AS product_weight_g,

    NULLIF(
        CASE
            WHEN product_length_cm < 0 THEN 0
            ELSE product_length_cm
        END, 0
    ) AS product_length_cm,

    NULLIF(
        CASE
            WHEN product_height_cm < 0 THEN 0
            ELSE product_height_cm
        END, 0
    ) AS product_height_cm,

    NULLIF(
        CASE
            WHEN product_width_cm < 0 THEN 0
            ELSE product_width_cm
        END, 0
    ) AS product_width_cm

FROM {{ ref('stg_raw__products') }}

WHERE product_id IS NOT NULL

{% if is_incremental() %}

    AND TRIM(product_id) NOT IN (
        SELECT product_id
        FROM {{ this }}
    )

{% endif %}