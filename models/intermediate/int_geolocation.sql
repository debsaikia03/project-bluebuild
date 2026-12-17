SELECT 

    {{ dbt_utils.generate_surrogate_key([
    'geolocation_zip_code_prefix',
    'geolocation_lat',
    'geolocation_lng',
    'geolocation_city',
    'geolocation_state'
    ]) }} AS geolocation_key,

    LPAD(
        TRIM(TO_VARCHAR(geolocation_zip_code_prefix)),
        5,
        '0'
    ) AS geolocation_zip_code_prefix,

    geolocation_lat,

    geolocation_lng,

    INITCAP(TRIM(geolocation_city))
        AS geolocation_city,

    UPPER(TRIM(geolocation_state))
        AS geolocation_state

FROM {{ ref('stg_raw__geolocation') }}

