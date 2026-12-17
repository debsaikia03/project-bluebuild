SELECT
    customer_id AS customer_record_id,
    customer_unique_id AS customer_id,

    LPAD(
        TRIM(TO_VARCHAR(customer_zip_code_prefix)),
        5,
        '0'
    ) AS customer_zip_code_prefix,

    INITCAP(TRIM(customer_city)) AS customer_city,
    UPPER(TRIM(customer_state)) AS customer_state

FROM {{ ref('stg_raw__customers') }}
