BEGIN;

INSERT INTO agricultural_units (
    district_name,
    area_ha,
    land_cover_type,
    geom,
    data_source,
    is_synthetic
)
SELECT
    TRIM("NAME_2"),
    LEAST(area_ha, ST_Area(geom) / 10000.0),
    'Cropland',
    ST_Multi(geom),
    'ESA WorldCover 2021 v200; GADM; QGIS',
    FALSE
FROM real_agricultural_staging
WHERE NOT EXISTS (
    SELECT 1
    FROM agricultural_units
    WHERE is_synthetic = FALSE
);

COMMIT;
