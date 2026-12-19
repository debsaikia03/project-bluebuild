
{{ config(materialized='table') }}

WITH payment_summary AS (

    SELECT
        order_id,
        SUM(payment_value) AS order_payment_value

    FROM {{ ref('int_payments') }}

    GROUP BY order_id

),

customer_orders AS (

    SELECT
        c.customer_id,
        o.order_id,
        o.order_purchase_timestamp,
        COALESCE(p.order_payment_value, 0) AS order_payment_value

    FROM {{ ref('int_orders') }} o

    INNER JOIN {{ ref('int_customers') }} c
        ON o.customer_record_id = c.customer_record_id

    LEFT JOIN payment_summary p
        ON o.order_id = p.order_id

)

SELECT
    customer_id,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(order_payment_value) AS total_spent,

    AVG(order_payment_value) AS average_order_value,

    MIN(order_purchase_timestamp) AS first_order_date,

    MAX(order_purchase_timestamp) AS last_order_date

FROM customer_orders

GROUP BY customer_id
