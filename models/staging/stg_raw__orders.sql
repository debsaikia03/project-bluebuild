WITH source AS (

    SELECT *
    FROM {{ source('raw_data', 'raw_orders') }}

),

renamed AS (

    SELECT
        order_id,
        customer_id,
        order_status,
        order_purchase_timestamp,
        order_approved_at,
        order_delivered_carrier_date,
        order_delivered_customer_date,
        order_estimated_delivery_date,
        loaded_at

    FROM source

)

SELECT * FROM renamed