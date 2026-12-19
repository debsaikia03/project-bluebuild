
{{ config(materialized='table') }}

WITH seller_order_summary AS (

    SELECT
        seller_id,
        order_id,

        COUNT(*) AS total_items,

        SUM(price) AS total_sales,

        SUM(freight_value) AS total_freight

    FROM {{ ref('int_order_items') }}

    GROUP BY
        seller_id,
        order_id

),

order_delivery AS (

    SELECT
        order_id,
        order_purchase_timestamp,
        order_delivered_customer_date,
        order_estimated_delivery_date,

        CASE
            WHEN order_delivered_customer_date IS NULL
                THEN NULL
            ELSE DATEDIFF(
                day,
                order_purchase_timestamp,
                order_delivered_customer_date
            )
        END AS delivery_days,

        CASE
            WHEN order_delivered_customer_date IS NULL
                THEN NULL
            WHEN order_delivered_customer_date >
                 order_estimated_delivery_date
                THEN 1
            ELSE 0
        END AS is_late

    FROM {{ ref('int_orders') }}

)

SELECT
    s.seller_id,

    COUNT(DISTINCT s.order_id) AS total_orders,

    SUM(s.total_items) AS total_items_sold,

    SUM(s.total_sales) AS total_sales,

    SUM(s.total_freight) AS total_freight,

    AVG(d.delivery_days) AS average_delivery_days,

    SUM(d.is_late) AS late_orders,

    COUNT(d.is_late) AS delivered_orders,

    ROUND(
        100.0 * SUM(d.is_late)
        / NULLIF(COUNT(d.is_late), 0),
        2
    ) AS late_delivery_percentage

FROM seller_order_summary s

LEFT JOIN order_delivery d
    ON s.order_id = d.order_id

GROUP BY s.seller_id
