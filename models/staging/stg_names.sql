SELECT
    State as state_abbr,
    Gender as gender,
    Year as birth_year,
    Name as baby_name,
    Births as total_births
FROM {{ source('raw_baby_names', 'names') }}
WHERE Name is NOT NULL