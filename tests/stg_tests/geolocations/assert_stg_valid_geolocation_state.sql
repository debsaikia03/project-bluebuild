SELECT *
FROM {{ ref('stg_raw__geolocation') }}
WHERE geolocation_state IS NOT NULL
  AND NOT REGEXP_LIKE(
      TRIM(geolocation_state),
      '^[A-Za-z]{2}$'
  )