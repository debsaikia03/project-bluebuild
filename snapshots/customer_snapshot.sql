
{% snapshot customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_record_id',
        strategy='check',
        check_cols=[
            'customer_id',
            'customer_zip_code_prefix',
            'customer_city',
            'customer_state'
        ]
    )
}}

SELECT
    customer_record_id,
    customer_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state

FROM {{ ref('int_customers') }}

{% endsnapshot %}
