
{{
    config(
        materialized='table'
    )
}}

SELECT
    {{ dbt_utils.generate_surrogate_key(['customer_record_id']) }}
        AS customer_key,

    customer_record_id,
    customer_id,

    customer_zip_code_prefix,
    customer_city,
    customer_state

FROM {{ ref('int_customers') }}
