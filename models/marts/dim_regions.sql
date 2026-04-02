SELECT DISTINCT
    state_abbr,
    region_name
FROM {{ ref('stg_regions') }}
WHERE state_abbr IS NOT NULL