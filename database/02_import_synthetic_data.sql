\set ON_ERROR_STOP on

BEGIN;

-- Prevent importing into non-empty project tables

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM agricultural_units)
    OR EXISTS (SELECT 1 FROM crop_records)
    OR EXISTS (SELECT 1 FROM satellite_observations)
    OR EXISTS (SELECT 1 FROM weather_observations)
    OR EXISTS (SELECT 1 FROM irrigation_points)
    OR EXISTS (SELECT 1 FROM drought_assessments)
    THEN
        RAISE EXCEPTION 'Project tables must be empty before initial import';
    END IF;
END $$;

-- 1. Agricultural units

\copy agricultural_units FROM 'data/synthetic/agricultural_units.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- 2. Crop records

\copy crop_records FROM 'data/synthetic/crop_records.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- 3. Satellite observations

\copy satellite_observations FROM 'data/synthetic/satellite_observations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- 4. Weather observations

\copy weather_observations FROM 'data/synthetic/weather_observations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- 5. Irrigation points

\copy irrigation_points FROM 'data/synthetic/irrigation_points.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- 6. Drought assessments

\copy drought_assessments FROM 'data/synthetic/drought_assessments.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- Reset identity sequences

SELECT setval(
    pg_get_serial_sequence('agricultural_units', 'unit_id'),
    (SELECT MAX(unit_id) FROM agricultural_units)
);

SELECT setval(
    pg_get_serial_sequence('crop_records', 'crop_record_id'),
    (SELECT MAX(crop_record_id) FROM crop_records)
);

SELECT setval(
    pg_get_serial_sequence('satellite_observations', 'observation_id'),
    (SELECT MAX(observation_id) FROM satellite_observations)
);

SELECT setval(
    pg_get_serial_sequence('weather_observations', 'weather_id'),
    (SELECT MAX(weather_id) FROM weather_observations)
);

SELECT setval(
    pg_get_serial_sequence('irrigation_points', 'irrigation_id'),
    (SELECT MAX(irrigation_id) FROM irrigation_points)
);

SELECT setval(
    pg_get_serial_sequence('drought_assessments', 'assessment_id'),
    (SELECT MAX(assessment_id) FROM drought_assessments)
);

COMMIT;