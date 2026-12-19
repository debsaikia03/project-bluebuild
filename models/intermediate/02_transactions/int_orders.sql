
{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='order_id'
    )
}}

SELECT
    TRIM(order_id) AS order_id,

    TRIM(customer_id) AS customer_record_id,

    {{ standardize_text('order_status') }} AS order_status,

    order_purchase_timestamp,

    order_approved_at,

    {{ clean_invalid_date(
        'order_delivered_carrier_date',
        'order_purchase_timestamp'
    ) }} AS order_delivered_carrier_date,

    order_delivered_customer_date,

    order_estimated_delivery_date

FROM {{ ref('stg_raw__orders') }}

WHERE order_id IS NOT NULL
