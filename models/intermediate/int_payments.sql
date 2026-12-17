
{{
    config(materialized='table')
}}

SELECT
    {{ dbt_utils.generate_surrogate_key([
        'order_id',
        'payment_sequential'
    ]) }} AS order_payment_key,

    TRIM(order_id) AS order_id,

    payment_sequential,

    LOWER(TRIM(payment_type)) AS payment_type,

    payment_installments,

    payment_value

FROM {{ ref('stg_raw__payments') }}

