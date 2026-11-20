-- Capa raw: datos tal como se importaron, sin limpieza analítica.
-- Todas las columnas se leen como texto (all_varchar = true).
CREATE SCHEMA IF NOT EXISTS raw;

CREATE OR REPLACE TABLE raw.vehiculos_electricos AS
SELECT *
FROM read_csv('data/raw/vehiculos_electricos.csv', all_varchar = true);