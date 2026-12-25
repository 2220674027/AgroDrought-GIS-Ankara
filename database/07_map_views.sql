-- Map 02: Real satellite indices

CREATE OR REPLACE VIEW v_real_satellite_indices AS
SELECT
    s.observation_id,
    a.unit_id,
    a.district_name,
    a.area_ha,
    s.observation_date,
    s.ndvi,
    s.ndmi,
    s.nddi,
    a.geom
FROM satellite_observations s
JOIN agricultural_units a ON s.unit_id = a.unit_id
WHERE s.is_synthetic = FALSE
AND a.is_synthetic = FALSE;


-- Map 03: Meteorological drought

CREATE OR REPLACE VIEW v_real_meteorological_drought AS
SELECT
    weather_id,
    observation_date,
    precipitation_mm,
    spi_value,
    CASE
        WHEN spi_value <= -2.0 THEN 'Extremely Dry'
        WHEN spi_value <= -1.5 THEN 'Severely Dry'
        WHEN spi_value <= -1.0 THEN 'Moderately Dry'
        WHEN spi_value < 1.0 THEN 'Near Normal'
        WHEN spi_value < 1.5 THEN 'Moderately Wet'
        WHEN spi_value < 2.0 THEN 'Very Wet'
        ELSE 'Extremely Wet'
    END AS spi_class,
    geom
FROM weather_observations
WHERE is_synthetic = FALSE
AND spi_value IS NOT NULL
AND observation_date = DATE '2023-01-01';


-- Map 04: Synthetic drought assessment

CREATE OR REPLACE VIEW v_synthetic_drought AS
SELECT
    d.assessment_id,
    a.unit_id,
    a.district_name,
    a.area_ha,
    d.assessment_date,
    d.drought_score,
    d.drought_class,
    d.methodology_version,
    a.geom
FROM drought_assessments d
JOIN agricultural_units a ON d.unit_id = a.unit_id
WHERE d.is_synthetic = TRUE
AND a.is_synthetic = TRUE
AND d.assessment_date = DATE '2025-08-01'
AND d.methodology_version = 'Synthetic-v1.0';
