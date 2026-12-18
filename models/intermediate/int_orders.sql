SELECT
    TRIM(order_id) AS order_id,
    TRIM(customer_id) AS customer_record_id,
    LOWER(TRIM(order_status)) AS order_status,

    order_purchase_timestamp,
    order_approved_at,

    CASE
        WHEN order_delivered_carrier_date < order_purchase_timestamp
        THEN NULL
        ELSE order_delivered_carrier_date
    END AS order_delivered_carrier_date,

    order_delivered_customer_date,
    order_estimated_delivery_date

FROM {{ ref('stg_raw__orders') }}

WHERE order_id IS NOT NULL