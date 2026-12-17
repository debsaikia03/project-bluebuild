SELECT
    {{ dbt_utils.generate_surrogate_key([
        'order_id',
        'order_item_id'
    ]) }} AS order_item_key,

    TRIM(order_id) AS order_id,
    order_item_id,
    TRIM(product_id) AS product_id,
    TRIM(seller_id) AS seller_id,
    shipping_limit_date,
    price,
    freight_value

FROM {{ ref('stg_raw__order_items') }}

WHERE order_id IS NOT NULL
  AND order_item_id IS NOT NULL