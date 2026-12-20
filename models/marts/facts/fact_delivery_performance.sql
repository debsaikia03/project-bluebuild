
{{
    config(
        materialized='table'
    )
}}

SELECT
    o.order_id,

    o.customer_record_id,
    fo.customer_key,

    purchase_date.date_key AS purchase_date_key,
    delivered_date.date_key AS delivered_date_key,
    estimated_date.date_key AS estimated_delivery_date_key,

    o.order_status,

    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    DATEDIFF(
        DAY,
        TO_DATE(o.order_purchase_timestamp),
        TO_DATE(o.order_delivered_customer_date)
    ) AS actual_delivery_days,

    DATEDIFF(
        DAY,
        TO_DATE(o.order_purchase_timestamp),
        TO_DATE(o.order_estimated_delivery_date)
    ) AS estimated_delivery_days,

    DATEDIFF(
        DAY,
        TO_DATE(o.order_estimated_delivery_date),
        TO_DATE(o.order_delivered_customer_date)
    ) AS delivery_delay_days,

    CASE
        WHEN o.order_delivered_customer_date IS NULL
            THEN 'not_delivered'
        WHEN TO_DATE(o.order_delivered_customer_date)
             <= TO_DATE(o.order_estimated_delivery_date)
            THEN 'on_time'
        ELSE 'late'
    END AS delivery_status,

    CASE
        WHEN o.order_delivered_customer_date IS NOT NULL
         AND TO_DATE(o.order_delivered_customer_date)
             > TO_DATE(o.order_estimated_delivery_date)
            THEN 1
        ELSE 0
    END AS is_late_delivery

FROM {{ ref('int_orders') }} o

LEFT JOIN {{ ref('fact_orders') }} fo
    ON o.order_id = fo.order_id

LEFT JOIN {{ ref('dim_date') }} purchase_date
    ON TO_DATE(o.order_purchase_timestamp) = purchase_date.full_date

LEFT JOIN {{ ref('dim_date') }} delivered_date
    ON TO_DATE(o.order_delivered_customer_date) = delivered_date.full_date

LEFT JOIN {{ ref('dim_date') }} estimated_date
    ON TO_DATE(o.order_estimated_delivery_date) = estimated_date.full_date
