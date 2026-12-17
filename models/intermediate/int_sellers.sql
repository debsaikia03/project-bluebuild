SELECT
    TRIM(seller_id) AS seller_id,

    LPAD(
        TRIM(TO_VARCHAR(seller_zip_code_prefix)),
        5,
        '0'
    ) AS seller_zip_code_prefix,

    INITCAP(TRIM(seller_city)) AS seller_city,

    UPPER(TRIM(seller_state)) AS seller_state

FROM {{ ref('stg_raw__sellers') }}
