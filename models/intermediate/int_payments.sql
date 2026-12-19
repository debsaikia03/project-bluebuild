
{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key=['order_id', 'payment_sequential']
    )
}}

SELECT
    {{ dbt_utils.generate_surrogate_key([
        'order_id',
        'payment_sequential'
    ]) }} AS order_payment_key,

    TRIM(order_id) AS order_id,

    payment_sequential,

    {{ standardize_text('payment_type') }} AS payment_type,

    payment_installments,

    payment_value

FROM {{ ref('stg_raw__payments') }}

WHERE order_id IS NOT NULL
  AND payment_sequential IS NOT NULL
