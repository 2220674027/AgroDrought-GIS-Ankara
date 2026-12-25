BEGIN;

INSERT INTO satellite_observations (
    unit_id,
    observation_date,
    ndvi,
    ndmi,
    nddi,
    valid_pixel_ratio,
    satellite_name,
    data_source,
    is_synthetic
)
SELECT
    a.unit_id,
    DATE '2025-08-28',
    s.ndvi_mean,
    s.ndmi_mean,
    s.nddi_mean,
    NULL,
    'Sentinel-2',
    'Copernicus Browser Sentinel-2 L2A',
    FALSE
FROM real_satellite_final_staging s
JOIN agricultural_units a
    ON ST_Equals(s.geom, a.geom)
WHERE a.is_synthetic = FALSE
ON CONFLICT (
    unit_id,
    observation_date,
    is_synthetic
) DO NOTHING;

COMMIT;
