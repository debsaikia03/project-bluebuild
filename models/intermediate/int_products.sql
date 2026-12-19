
{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='product_id'
    )
}}

SELECT
    TRIM(product_id) AS product_id,

    {{ standardize_text('product_category_name') }}
        AS product_category_name,

    product_name_length,
    product_description_length,
    product_photos_qty,

    {{ clean_negative_values('product_weight_g') }}
        AS product_weight_g,

    {{ clean_negative_values('product_length_cm') }}
        AS product_length_cm,

    {{ clean_negative_values('product_height_cm') }}
        AS product_height_cm,

    {{ clean_negative_values('product_width_cm') }}
        AS product_width_cm

FROM {{ ref('stg_raw__products') }}

WHERE product_id IS NOT NULL

{% if is_incremental() %}

    AND TRIM(product_id) NOT IN (
        SELECT product_id
        FROM {{ this }}
    )

{% endif %}