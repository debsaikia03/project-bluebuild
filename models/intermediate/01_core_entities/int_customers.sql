
{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

SELECT
    TRIM(customer_id) AS customer_record_id,

    TRIM(customer_unique_id) AS customer_id,

    {{ standardize_zip_code('customer_zip_code_prefix') }}
        AS customer_zip_code_prefix,

    {{ standardize_text('customer_city', 'initcap') }}
        AS customer_city,

    {{ standardize_text('customer_state', 'upper') }}
        AS customer_state

FROM {{ ref('stg_raw__customers') }}

WHERE customer_id IS NOT NULL

{% if is_incremental() %}

    AND NOT EXISTS (
        SELECT 1
        FROM {{ this }} AS existing
        WHERE existing.customer_record_id = customer_id
    )

{% endif %}
