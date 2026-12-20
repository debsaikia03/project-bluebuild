
{{
    config(
        materialized='table'
    )
}}

SELECT
    {{ dbt_utils.generate_surrogate_key([
        'p.order_id',
        'p.payment_sequential'
    ]) }} AS payment_key,

    p.order_id,
    p.payment_sequential,

    o.customer_key,
    o.purchase_date_key AS payment_order_date_key,

    p.payment_type,
    p.payment_installments,
    p.payment_value

FROM {{ ref('int_payments') }} p

LEFT JOIN {{ ref('fact_orders') }} o
    ON p.order_id = o.order_id