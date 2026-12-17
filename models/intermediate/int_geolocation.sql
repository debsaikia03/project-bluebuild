WITH cleaned_data AS (

    SELECT
        LPAD(TRIM(TO_VARCHAR(geolocation_zip_code_prefix)), 5, '0')
            AS geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        INITCAP(TRIM(geolocation_city)) AS geolocation_city,
        UPPER(TRIM(geolocation_state)) AS geolocation_state

    FROM {{ ref('stg_raw__geolocation') }}

    WHERE geolocation_zip_code_prefix IS NOT NULL
      AND geolocation_lat IS NOT NULL
      AND geolocation_lng IS NOT NULL

),

deduplicated_data AS (

    SELECT *
    FROM cleaned_data

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY
            geolocation_zip_code_prefix,
            geolocation_lat,
            geolocation_lng,
            geolocation_city,
            geolocation_state
        ORDER BY geolocation_zip_code_prefix
    ) = 1

)

SELECT
    {{ dbt_utils.generate_surrogate_key([
        'geolocation_zip_code_prefix',
        'geolocation_lat',
        'geolocation_lng',
        'geolocation_city',
        'geolocation_state'
    ]) }} AS geolocation_key,

    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state

FROM deduplicated_data