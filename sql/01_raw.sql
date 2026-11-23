CREATE SCHEMA IF NOT EXISTS raw;

CREATE OR REPLACE TABLE raw.vehiculos_electricos AS
SELECT *
FROM read_csv('data/raw/vehiculos_electricos.csv', all_varchar = true);