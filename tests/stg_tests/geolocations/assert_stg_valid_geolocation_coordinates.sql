SELECT *
FROM {{ ref('stg_raw__geolocation') }}
WHERE
    (geolocation_lat IS NOT NULL
     AND geolocation_lat NOT BETWEEN -90 AND 90)
 OR (geolocation_lng IS NOT NULL
     AND geolocation_lng NOT BETWEEN -180 AND 180)