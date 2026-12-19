
{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

SELECT
    TRIM(seller_id) AS seller_id,

    {{ standardize_zip_code('seller_zip_code_prefix') }}
        AS seller_zip_code_prefix,

    {{ standardize_text('seller_city', 'initcap') }}
        AS seller_city,

    {{ standardize_text('seller_state', 'upper') }}
        AS seller_state

FROM {{ ref('stg_raw__sellers') }}

WHERE seller_id IS NOT NULL

{% if is_incremental() %}

    AND NOT EXISTS (
        SELECT 1
        FROM {{ this }} AS existing
        WHERE existing.seller_id = seller_id
    )

{% endif %}
