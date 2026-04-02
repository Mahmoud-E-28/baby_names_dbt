SELECT
    names.state_abbr,
    regions.region_name,
    names.gender,
    names.birth_year,
    names.baby_name,
    names.total_births
FROM {{ ref('stg_names') }} AS names
INNER JOIN {{ ref('dim_regions') }} AS regions
    ON names.state_abbr = regions.state_abbr
WHERE names.baby_name IS NOT NULL