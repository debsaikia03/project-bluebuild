
{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='customer_record_id'
    )
}}

SELECT
    TRIM(s.customer_id) AS customer_record_id,
    TRIM(s.customer_unique_id) AS customer_id,

    {{ standardize_zip_code('s.customer_zip_code_prefix') }}
        AS customer_zip_code_prefix,

    {{ standardize_text('s.customer_city', 'initcap') }}
        AS customer_city,

    {{ standardize_text('s.customer_state', 'upper') }}
        AS customer_state

FROM {{ ref('stg_raw__customers') }} s

WHERE s.customer_id IS NOT NULL
