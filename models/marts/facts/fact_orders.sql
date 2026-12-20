
{{
    config(
        materialized='table'
    )
}}

SELECT
    o.order_id,

    c.customer_key,

    purchase_date.date_key AS purchase_date_key,
    approval_date.date_key AS approval_date_key,
    delivery_date.date_key AS delivery_date_key,

    o.order_status,

    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date

FROM {{ ref('int_orders') }} o

LEFT JOIN {{ ref('dim_customers') }} c
    ON o.customer_record_id = c.customer_record_id

LEFT JOIN {{ ref('dim_date') }} purchase_date
    ON TO_DATE(o.order_purchase_timestamp) = purchase_date.full_date

LEFT JOIN {{ ref('dim_date') }} approval_date
    ON TO_DATE(o.order_approved_at) = approval_date.full_date

LEFT JOIN {{ ref('dim_date') }} delivery_date
    ON TO_DATE(o.order_delivered_customer_date) = delivery_date.full_date
