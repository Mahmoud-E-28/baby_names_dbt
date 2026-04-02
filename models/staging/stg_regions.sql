SELECT
    State as state_abbr,
    Region as region_name
FROM {{ source('raw_baby_names', 'regions') }}
WHERE State is NOT NULL