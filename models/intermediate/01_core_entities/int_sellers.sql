
{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='seller_id'
    )
}}

SELECT
    TRIM(s.seller_id) AS seller_id,

    {{ standardize_zip_code('s.seller_zip_code_prefix') }}
        AS seller_zip_code_prefix,

    {{ standardize_text('s.seller_city', 'initcap') }}
        AS seller_city,

    {{ standardize_text('s.seller_state', 'upper') }}
        AS seller_state

FROM {{ ref('stg_raw__sellers') }} s

WHERE s.seller_id IS NOT NULL
