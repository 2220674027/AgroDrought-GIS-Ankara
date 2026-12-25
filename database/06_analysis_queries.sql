-- Q01: District-level satellite index analysis
-- Real Sentinel-2 observations

SELECT
    a.district_name,
    COUNT(*) AS observed_units,
    ROUND(SUM(a.area_ha)::numeric, 2)
        AS cropland_area_ha,
    ROUND(AVG(s.ndvi)::numeric, 4) AS mean_ndvi,
    ROUND(AVG(s.ndmi)::numeric, 4) AS mean_ndmi,
    ROUND(AVG(s.nddi)::numeric, 4) AS mean_nddi
FROM satellite_observations s
JOIN agricultural_units a
    ON s.unit_id = a.unit_id
WHERE s.is_synthetic = FALSE
AND a.is_synthetic = FALSE
AND s.observation_date = DATE '2025-08-28'
GROUP BY a.district_name
ORDER BY mean_ndvi ASC;


-- Q02: Severe and extreme drought observations
-- Synthetic data

SELECT
    a.district_name,
    d.drought_class,
    COUNT(*) AS total_assessments,
    ROUND(AVG(d.drought_score)::numeric, 2)
        AS mean_drought_score
FROM drought_assessments d
JOIN agricultural_units a
    ON d.unit_id = a.unit_id
WHERE d.is_synthetic = TRUE
AND a.is_synthetic = TRUE
AND d.drought_class IN ('Severe', 'Extreme')
GROUP BY a.district_name, d.drought_class
ORDER BY mean_drought_score DESC;



-- Q03: District-level drought area percentage
-- Synthetic data, August 2025

SELECT
    a.district_name,
    COUNT(*) AS assessed_units,

    ROUND(SUM(a.area_ha)::numeric, 2)
        AS assessed_area_ha,

    ROUND(
        SUM(
            CASE
                WHEN d.drought_class IN
                    ('Moderate', 'Severe', 'Extreme')
                THEN a.area_ha
                ELSE 0
            END
        )::numeric, 2
    ) AS drought_area_ha,

    ROUND(
        (
            100.0 * SUM(
                CASE
                    WHEN d.drought_class IN
                        ('Moderate', 'Severe', 'Extreme')
                    THEN a.area_ha
                    ELSE 0
                END
            ) / NULLIF(SUM(a.area_ha), 0)
        )::numeric, 2
    ) AS drought_area_percentage

FROM drought_assessments d
JOIN agricultural_units a
    ON d.unit_id = a.unit_id
WHERE d.is_synthetic = TRUE
AND a.is_synthetic = TRUE
AND d.assessment_date = DATE '2025-08-01'
AND d.methodology_version = 'Synthetic-v1.0'
GROUP BY a.district_name
ORDER BY drought_area_percentage DESC;


-- Q04: Drought-affected units near irrigation points
-- Synthetic data, August 2025

SELECT
    a.unit_id,
    a.district_name,
    d.drought_class,
    COUNT(i.irrigation_id) AS nearby_irrigation_points
FROM drought_assessments d
JOIN agricultural_units a
    ON d.unit_id = a.unit_id
JOIN irrigation_points i
    ON ST_DWithin(a.geom, i.geom, 2000)
WHERE d.is_synthetic = TRUE
AND a.is_synthetic = TRUE
AND i.is_synthetic = TRUE
AND d.assessment_date = DATE '2025-08-01'
AND d.methodology_version = 'Synthetic-v1.0'
AND d.drought_class IN ('Severe', 'Extreme')
GROUP BY a.unit_id, a.district_name, d.drought_class
ORDER BY nearby_irrigation_points DESC
LIMIT 20;

-- Q05: Nearest irrigation point for drought-affected units
-- Synthetic data, August 2025

SELECT
    a.unit_id,
    a.district_name,
    d.drought_class,
    nearest.irrigation_id,
    ROUND(nearest.distance_m::numeric, 2)
        AS distance_m
FROM drought_assessments d
JOIN agricultural_units a
    ON d.unit_id = a.unit_id
CROSS JOIN LATERAL (
    SELECT
        i.irrigation_id,
        ST_Distance(a.geom, i.geom) AS distance_m
    FROM irrigation_points i
    WHERE i.is_synthetic = TRUE
    ORDER BY ST_Distance(a.geom, i.geom)
    LIMIT 1
) nearest
WHERE d.is_synthetic = TRUE
AND a.is_synthetic = TRUE
AND d.assessment_date = DATE '2025-08-01'
AND d.methodology_version = 'Synthetic-v1.0'
AND d.drought_class IN ('Severe', 'Extreme')
ORDER BY nearest.distance_m DESC
LIMIT 20;

-- Q06: Annual meteorological drought comparison
-- Real CHIRPS observations

SELECT
    EXTRACT(YEAR FROM observation_date)::int AS year,
    COUNT(DISTINCT observation_date) AS months,
    COUNT(*) AS total_records,
    ROUND(AVG(spi_value)::numeric, 3) AS mean_spi,
    ROUND(AVG(precipitation_mm)::numeric, 2)
        AS mean_monthly_rainfall_mm,
    COUNT(*) FILTER (
        WHERE spi_value <= -1
    ) AS drought_records,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE spi_value <= -1
        ) / COUNT(*), 2
    ) AS drought_percentage
FROM weather_observations
WHERE is_synthetic = FALSE
GROUP BY 1
ORDER BY 1;


-- Q07: Agricultural units with recurring drought
-- Synthetic data

SELECT
    a.unit_id,
    a.district_name,
    COUNT(*) AS drought_occurrences,
    ROUND(AVG(d.drought_score)::numeric, 2)
        AS mean_drought_score,
    MIN(d.assessment_date) AS first_occurrence,
    MAX(d.assessment_date) AS last_occurrence
FROM drought_assessments d
JOIN agricultural_units a
    ON d.unit_id = a.unit_id
WHERE d.is_synthetic = TRUE
AND a.is_synthetic = TRUE
AND d.methodology_version = 'Synthetic-v1.0'
AND d.drought_class IN ('Severe', 'Extreme')
GROUP BY a.unit_id, a.district_name
HAVING COUNT(*) >= 5
ORDER BY drought_occurrences DESC,
         mean_drought_score DESC
LIMIT 20;

-- Q08: Correlation between vegetation and drought indices
-- Synthetic matched observations

SELECT
    COUNT(*) AS matched_records,

    ROUND(
        CORR(s.ndvi, w.spi_value)::numeric, 4
    ) AS ndvi_spi_correlation,

    ROUND(
        CORR(s.ndmi, w.spi_value)::numeric, 4
    ) AS ndmi_spi_correlation,

    ROUND(
        CORR(s.nddi, w.spi_value)::numeric, 4
    ) AS nddi_spi_correlation,

    ROUND(
        CORR(d.drought_score, w.spi_value)::numeric, 4
    ) AS score_spi_correlation

FROM drought_assessments d
JOIN satellite_observations s
    ON d.observation_id = s.observation_id
    AND d.unit_id = s.unit_id
    AND d.assessment_date = s.observation_date
JOIN weather_observations w
    ON d.weather_id = w.weather_id
    AND d.assessment_date = w.observation_date
WHERE d.is_synthetic = TRUE
AND s.is_synthetic = TRUE
AND w.is_synthetic = TRUE
AND d.methodology_version = 'Synthetic-v1.0';




