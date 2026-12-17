SELECT *
FROM {{ ref('int_geolocation') }}
WHERE NOT REGEXP_LIKE(geolocation_state, '^[A-Z]{2}$')