SELECT *
FROM {{ ref('stg_raw__sellers') }}
WHERE seller_city IS NULL
   OR TRIM(seller_city) = ''