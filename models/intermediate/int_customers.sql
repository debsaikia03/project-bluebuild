{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

SELECT
    TRIM(customer_id) AS customer_record_id,
    TRIM(customer_unique_id) AS customer_id,
    LPAD(
        TRIM(TO_VARCHAR(customer_zip_code_prefix)),
        5,
        '0'
    ) AS customer_zip_code_prefix,
    INITCAP(TRIM(customer_city)) AS customer_city,
    UPPER(TRIM(customer_state)) AS customer_state

FROM {{ ref('stg_raw__customers') }}

WHERE customer_id IS NOT NULL

{% if is_incremental() %}

    AND customer_id NOT IN (
        SELECT customer_record_id
        FROM {{ this }}
    )

{% endif %}