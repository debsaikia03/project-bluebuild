{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

SELECT
    {{ dbt_utils.generate_surrogate_key([
        'review_id',
        'order_id'
    ]) }} AS order_review_key,

    TRIM(review_id) AS review_id,
    TRIM(order_id) AS order_id,
    review_score,

    NULLIF(TRIM(review_comment_title), '')
        AS review_comment_title,

    NULLIF(TRIM(review_comment_message), '')
        AS review_comment_message,

    review_creation_date,
    review_answer_timestamp

FROM {{ ref('stg_raw__order_reviews') }}

WHERE review_id IS NOT NULL
  AND order_id IS NOT NULL

{% if is_incremental() %}
    AND NOT EXISTS (
        SELECT 1
        FROM {{ this }} AS existing
        WHERE existing.order_review_key =
            {{ dbt_utils.generate_surrogate_key([
                'review_id',
                'order_id'
            ]) }}
    )
{% endif %}