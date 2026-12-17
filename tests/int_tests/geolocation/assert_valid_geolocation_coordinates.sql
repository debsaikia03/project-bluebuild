SELECT *
FROM {{ ref('int_geolocation') }}
WHERE geolocation_lat NOT BETWEEN -90 AND 90
   OR geolocation_lng NOT BETWEEN -180 AND 180