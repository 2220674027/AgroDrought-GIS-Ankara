BEGIN;

DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM weather_observations
        WHERE is_synthetic = FALSE
    ) THEN
        RAISE EXCEPTION 'Real weather records already exist';
    END IF;
END $$;

\copy weather_observations (observation_date, precipitation_mm, spi_value, spi_scale, geom, data_source, is_synthetic) FROM 'data/real/chirps/processed/weather_observations_real.csv' WITH (FORMAT CSV, HEADER TRUE);

COMMIT;
