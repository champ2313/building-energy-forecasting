-- Build the project database from the raw BDG2 CSV files.
-- Run from the repository root, e.g. in Python:
--   duckdb.connect("data/bdg2.duckdb").execute(open("sql/01_load.sql").read())

-- 1. One row per building
CREATE OR REPLACE TABLE buildings AS
SELECT
    building_id,
    site_id,
    primaryspaceusage      AS use_type,
    sub_primaryspaceusage  AS sub_use_type,
    sqm                    AS floor_area_m2,
    yearbuilt              AS year_built,
    timezone
FROM read_csv_auto('data/raw/metadata.csv');

-- 2. Hourly weather per site
CREATE OR REPLACE TABLE weather AS
SELECT
    CAST(timestamp AS TIMESTAMP) AS ts,
    site_id,
    airTemperature  AS air_temp_c,
    dewTemperature  AS dew_temp_c,
    windSpeed       AS wind_speed_ms,
    cloudCoverage   AS cloud_oktas
FROM read_csv_auto('data/raw/weather.csv');

-- 3. Hourly electricity, reshaped from "one column per building" (wide)
--    to "one row per building per hour" (long), which is what SQL and ML want.
CREATE OR REPLACE TABLE electricity AS
SELECT
    CAST(timestamp AS TIMESTAMP) AS ts,
    building_id,
    kwh
FROM (
    UNPIVOT (
        -- a few all-empty columns load as text, so cast every meter column to a number
        SELECT timestamp, TRY_CAST(COLUMNS(* EXCLUDE (timestamp)) AS DOUBLE)
        FROM read_csv_auto('data/raw/electricity_cleaned.csv')
    )
    ON COLUMNS(* EXCLUDE (timestamp))
    INTO NAME building_id VALUE kwh
)
WHERE kwh IS NOT NULL;
