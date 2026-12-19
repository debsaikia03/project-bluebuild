{{ config(materialized='table') }}

SELECT
    order_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date,

    DATEDIFF(
        day,
        order_purchase_timestamp,
        order_delivered_customer_date
    ) AS actual_delivery_days,

    DATEDIFF(
        day,
        order_purchase_timestamp,
        order_estimated_delivery_date
    ) AS estimated_delivery_days,

    DATEDIFF(
        day,
        order_estimated_delivery_date,
        order_delivered_customer_date
    ) AS delivery_delay_days,

    CASE
        WHEN order_delivered_customer_date IS NULL
            THEN 'not_delivered'
        WHEN order_delivered_customer_date < order_estimated_delivery_date
            THEN 'early'
        WHEN order_delivered_customer_date = order_estimated_delivery_date
            THEN 'on_time'
        ELSE 'late'
    END AS delivery_performance

FROM {{ ref('int_orders') }}