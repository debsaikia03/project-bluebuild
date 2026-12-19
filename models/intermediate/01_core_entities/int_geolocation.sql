
{{ config(materialized='table') }}

WITH cleaned_data AS (

    SELECT
        {{ standardize_zip_code('geolocation_zip_code_prefix') }}
            AS geolocation_zip_code_prefix,

        geolocation_lat,
        geolocation_lng,

        {{ standardize_text('geolocation_city', 'initcap') }}
            AS geolocation_city,

        {{ standardize_text('geolocation_state', 'upper') }}
            AS geolocation_state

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
