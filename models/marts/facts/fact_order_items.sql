
{{
    config(
        materialized='table'
    )
}}

SELECT
    {{ dbt_utils.generate_surrogate_key([
        'oi.order_id',
        'oi.order_item_id'
    ]) }} AS order_item_key,

    oi.order_id,
    oi.order_item_id,

    o.customer_key,
    p.product_key,
    s.seller_key,

    o.purchase_date_key,

    shipping_date.date_key AS shipping_limit_date_key,

    oi.price,
    oi.freight_value,
    oi.shipping_limit_date

FROM {{ ref('int_order_items') }} oi

LEFT JOIN {{ ref('fact_orders') }} o
    ON oi.order_id = o.order_id

LEFT JOIN {{ ref('dim_products') }} p
    ON oi.product_id = p.product_id

LEFT JOIN {{ ref('dim_sellers') }} s
    ON oi.seller_id = s.seller_id

LEFT JOIN {{ ref('dim_date') }} shipping_date
    ON TO_DATE(oi.shipping_limit_date) = shipping_date.full_date
